// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:yes_gurl/flutter_flow/flutter_flow_icon_button.dart';
import 'dart:async';
import '/auth/firebase_auth/auth_util.dart';
import 'package:yes_gurl/communities/messagereport/messagereport_widget.dart';
import '/index.dart';

class CommunityMessages extends StatefulWidget {
  const CommunityMessages({
    super.key,
    this.width,
    this.height,
    required this.community,
    this.member,
    required this.isMember,
  });

  final double? width;
  final double? height;
  final CommunityRecord community;
  final MembersRecord? member;
  final bool isMember;

  @override
  State<CommunityMessages> createState() => _CommunityMessagesState();
}

class _CommunityMessagesState extends State<CommunityMessages> {
  static const int _pageSize = 20;
  static const int _visitorLimit = 3;

  /// Max values per Firestore `whereIn`. Current backends allow 30; 10 is the
  /// value that is safe on every SDK version. Raise it if you want fewer
  /// listeners.
  static const int _whereInLimit = 10;

  /// Max replies kept per root (same cap the old per-root query used).
  static const int _repliesPerRoot = 30;

  /// Coalesces bursts of snapshot events into one rebuild (~1 frame).
  static const Duration _rebuildDelay = Duration(milliseconds: 16);

  static final DateTime _epoch = DateTime.fromMillisecondsSinceEpoch(0);

  static const Widget _pagingSpinner = Padding(
    padding: EdgeInsets.symmetric(vertical: 8.0),
    child: Center(
      child: SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          color: Color(0xFFFE99AB),
        ),
      ),
    ),
  );

  final TextEditingController _replyController = TextEditingController();

  // ── Subscriptions ────────────────────────────────────────────────────────
  StreamSubscription? _rootSub;
  StreamSubscription? _latestRepliesSub;
  final List<StreamSubscription> _pageSubs = []; // older root pages
  final List<StreamSubscription> _replySubs = []; // one per chunk of roots

  // ── Data ─────────────────────────────────────────────────────────────────
  /// Newest-N window, kept live by the root query.
  final Map<String, MessagesRecord> _liveRoots = {};

  /// Roots loaded by pagination, plus roots that scrolled out of the live
  /// window after the user paged (so they never disappear from the list).
  final Map<String, MessagesRecord> _olderRoots = {};

  /// Derived: merged + sorted newest-first. Only rebuilt when roots change.
  List<MessagesRecord> _roots = const [];
  Map<String, int> _rootIndex = const {};

  /// parentId -> replies, oldest first.
  final Map<String, List<MessagesRecord>> _replies = {};

  /// Root ids that already have a reply listener.
  final Set<String> _replyListened = {};

  /// Memoized card widgets (identical instance => Flutter skips the subtree).
  final Map<String, _CachedCard> _cardCache = {};

  // ── Pagination / UI state ────────────────────────────────────────────────
  ScrollPosition? _parentPosition;
  DocumentSnapshot? _cursor; // last document loaded so far
  DocumentReference? _replyingTo;

  bool _loading = true;
  bool _loadingOlder = false;
  bool _sendingReply = false;
  bool _hasMore = true;
  bool _pagedBeyondLive = false;
  bool _firstRootSnapshot = true;

  /// Bumped on every (re)subscription so stale async work can bail out.
  int _generation = 0;

  Timer? _rebuildTimer;
  bool _rootsDirty = false;

  int get _liveLimit => widget.isMember ? _pageSize : _visitorLimit;

  // ─── Sorting ──────────────────────────────────────────────────────────────

  static int _newestFirst(MessagesRecord a, MessagesRecord b) {
    final c = (b.createdAt ?? _epoch).compareTo(a.createdAt ?? _epoch);
    return c != 0 ? c : b.reference.id.compareTo(a.reference.id);
  }

  static int _oldestFirst(MessagesRecord a, MessagesRecord b) {
    final c = (a.createdAt ?? _epoch).compareTo(b.createdAt ?? _epoch);
    return c != 0 ? c : a.reference.id.compareTo(b.reference.id);
  }

  // ─── Lifecycle ────────────────────────────────────────────────────────────

  @override
  void initState() {
    super.initState();
    _listen();
    WidgetsBinding.instance.addPostFrameCallback((_) => _bindParentScroll());
  }

  @override
  void didUpdateWidget(covariant CommunityMessages oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.community.reference.path != widget.community.reference.path) {
      _liveRoots.clear();
      _olderRoots.clear();
      _roots = const [];
      _rootIndex = const {};
      _replies.clear();
      _cardCache.clear();
      _replyingTo = null;
      _listen(forceLoading: true);
      return;
    }

    if (oldWidget.isMember != widget.isMember) {
      _cardCache.clear(); // onReply availability changed
      _listen();
      return;
    }

    // Cards capture member/community, so cached cards are only valid while
    // those are the same instances.
    if (!identical(oldWidget.member, widget.member) ||
        !identical(oldWidget.community, widget.community)) {
      _cardCache.clear();
    }
  }

  @override
  void dispose() {
    _rebuildTimer?.cancel();
    _rootSub?.cancel();
    _latestRepliesSub?.cancel();
    _cancelAll(_pageSubs);
    _cancelAll(_replySubs);
    _parentPosition?.removeListener(_onScroll);
    _replyController.dispose();
    super.dispose();
  }

  void _cancelAll(List<StreamSubscription> subs) {
    for (final sub in subs) {
      sub.cancel();
    }
    subs.clear();
  }

  // ─── Listeners ────────────────────────────────────────────────────────────

  void _listen({bool forceLoading = false}) {
    _generation++;

    _rootSub?.cancel();
    _latestRepliesSub?.cancel();
    _cancelAll(_pageSubs);
    _cancelAll(_replySubs);
    _replyListened.clear();

    // Paging state belongs to the current root listener — start over.
    _olderRoots.clear();
    _cursor = null;
    _pagedBeyondLive = false;
    _firstRootSnapshot = true;
    _loadingOlder = false;
    _hasMore = widget.isMember;

    if (_roots.isEmpty || forceLoading) {
      _loading = true;
    }

    final messages = MessagesRecord.collection(widget.community.reference);

    // Live window of the newest root messages.
    _rootSub = messages
        .where('isReply', isEqualTo: false)
        .orderBy('created_at', descending: true)
        .limit(_liveLimit)
        .snapshots()
        .listen(_onRootSnapshot, onError: (_) {
      if (!mounted) return;
      setState(() => _loading = false);
    });

    // Newest replies — covers replies to roots that arrive while we're open.
    _latestRepliesSub = messages
        .where('isReply', isEqualTo: true)
        .orderBy('created_at', descending: true)
        .limit(_liveLimit)
        .snapshots()
        .listen(
          (snapshot) => _onRepliesSnapshot(snapshot, honorRemovals: false),
          onError: (_) {},
        );
  }

  // ── Roots (live window) ───────────────────────────────────────────────────

  void _onRootSnapshot(QuerySnapshot snapshot) {
    if (!mounted) return;

    if (_firstRootSnapshot) {
      _firstRootSnapshot = false;
      _liveRoots.clear();
      for (final doc in snapshot.docs) {
        _liveRoots[doc.id] = MessagesRecord.fromSnapshot(doc);
      }
      _trackWindow(snapshot);
      _listenRepliesFor(_liveRoots.values.toList());
      _rebuildRoots();
      _pruneCardCache();
      // Render roots immediately; replies stream in as their listeners fire.
      setState(() => _loading = false);
      _afterLayout();
      return;
    }

    // Metadata-only event: nothing to do.
    if (snapshot.docChanges.isEmpty) return;

    final removedIds = <String>[];
    for (final change in snapshot.docChanges) {
      final id = change.doc.id;
      if (change.type == DocumentChangeType.removed) {
        removedIds.add(id);
        continue;
      }
      _liveRoots[id] = MessagesRecord.fromSnapshot(change.doc);
      _olderRoots.remove(id);
    }

    if (removedIds.isNotEmpty) {
      // A root leaves the window either because it was deleted, or because
      // newer roots pushed it out. Pushed-out roots are older than (or as old
      // as) the oldest root still in the window. Once the user has paged we
      // must keep those, otherwise a gap appears between window and pages.
      final lastId = snapshot.docs.isEmpty ? null : snapshot.docs.last.id;
      final windowOldest =
          lastId == null ? null : _liveRoots[lastId]?.createdAt;

      for (final id in removedIds) {
        final old = _liveRoots.remove(id);
        if (old != null &&
            _pagedBeyondLive &&
            _leftLiveWindow(old, windowOldest)) {
          _olderRoots[id] = old;
        } else {
          _olderRoots.remove(id);
        }
      }
    }

    _trackWindow(snapshot);
    _scheduleRebuild(rootsChanged: true);
  }

  bool _leftLiveWindow(MessagesRecord root, DateTime? windowOldest) {
    final t = root.createdAt;
    return t != null && windowOldest != null && !t.isAfter(windowOldest);
  }

  /// Until the user pages, the cursor simply follows the end of the window.
  void _trackWindow(QuerySnapshot snapshot) {
    if (_pagedBeyondLive) return;
    _cursor = snapshot.docs.isEmpty ? null : snapshot.docs.last;
    _hasMore = widget.isMember && snapshot.docs.length == _liveLimit;
  }

  // ── Replies ───────────────────────────────────────────────────────────────

  /// One listener per chunk of roots (instead of one query per root and one
  /// listener per reply).
  void _listenRepliesFor(Iterable<MessagesRecord> roots) {
    final refs = <DocumentReference>[];
    for (final root in roots) {
      if (_replyListened.add(root.reference.id)) {
        refs.add(root.reference);
      }
    }
    if (refs.isEmpty) return;

    final messages = MessagesRecord.collection(widget.community.reference);

    for (var start = 0; start < refs.length; start += _whereInLimit) {
      final end = start + _whereInLimit < refs.length
          ? start + _whereInLimit
          : refs.length;
      final chunk = refs.sublist(start, end);

      _replySubs.add(
        messages
            .where('reply_message', whereIn: chunk)
            .orderBy('created_at')
            .limit(chunk.length * _repliesPerRoot)
            .snapshots()
            .listen(
              (snapshot) => _onRepliesSnapshot(snapshot, honorRemovals: true),
              onError: (_) {},
            ),
      );
    }
  }

  /// Applies only the changed docs. [honorRemovals] is false for the
  /// "newest replies" window, where `removed` just means "scrolled out".
  void _onRepliesSnapshot(
    QuerySnapshot snapshot, {
    required bool honorRemovals,
  }) {
    if (!mounted || snapshot.docChanges.isEmpty) return;

    final touched = <String>{};
    var changed = false;

    for (final change in snapshot.docChanges) {
      final reply = MessagesRecord.fromSnapshot(change.doc);
      final parentId = reply.replyMessage?.id;
      if (parentId == null) continue;

      final list = _replies.putIfAbsent(parentId, () => <MessagesRecord>[]);
      final idx = list.indexWhere((m) => m.reference.id == reply.reference.id);

      if (change.type == DocumentChangeType.removed) {
        if (honorRemovals && idx >= 0) {
          list.removeAt(idx);
          changed = true;
        }
        continue;
      }

      if (idx >= 0) {
        // Same doc delivered by two overlapping listeners — keep the existing
        // instance so its card is not rebuilt for nothing.
        if (change.type == DocumentChangeType.added) continue;
        list[idx] = reply;
      } else {
        list.add(reply);
        touched.add(parentId);
      }
      changed = true;
    }

    for (final id in touched) {
      _replies[id]?.sort(_oldestFirst);
    }
    if (changed) _scheduleRebuild();
  }

  // ─── Derived state / rebuild scheduling ───────────────────────────────────

  void _rebuildRoots() {
    final merged = <String, MessagesRecord>{..._olderRoots, ..._liveRoots};
    final list = merged.values.toList()..sort(_newestFirst);
    final visible = (widget.isMember || list.length <= _visitorLimit)
        ? list
        : list.sublist(0, _visitorLimit);
    _roots = visible;
    _rootIndex = {
      for (var i = 0; i < visible.length; i++) visible[i].reference.id: i,
    };
  }

  /// Drops cached cards for messages that are no longer displayed.
  void _pruneCardCache() {
    if (_cardCache.isEmpty) return;
    final alive = <String>{};
    for (final root in _roots) {
      final id = root.reference.id;
      alive.add(id);
      final replies = _replies[id];
      if (replies != null) {
        for (final reply in replies) {
          alive.add(reply.reference.id);
        }
      }
    }
    _cardCache.removeWhere((id, _) => !alive.contains(id));
  }

  /// One setState per ~frame no matter how many snapshot events arrive.
  /// (A Timer is used on purpose: addPostFrameCallback does not schedule a
  /// frame, so on an idle screen the update could be delayed indefinitely.)
  void _scheduleRebuild({bool rootsChanged = false}) {
    _rootsDirty = _rootsDirty || rootsChanged;
    _rebuildTimer ??= Timer(_rebuildDelay, () {
      _rebuildTimer = null;
      if (!mounted) return;
      final rebuildRoots = _rootsDirty;
      if (rebuildRoots) {
        _rootsDirty = false;
        _rebuildRoots();
      }
      _pruneCardCache();
      setState(() {});
      if (rebuildRoots) _afterLayout();
    });
  }

  void _afterLayout() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _bindParentScroll();
      _onScroll();
    });
  }

  // ─── Pagination ───────────────────────────────────────────────────────────

  void _bindParentScroll() {
    if (!mounted) return;
    final position = Scrollable.maybeOf(context)?.position;
    if (position == null || identical(position, _parentPosition)) return;
    _parentPosition?.removeListener(_onScroll);
    _parentPosition = position;
    _parentPosition!.addListener(_onScroll);
  }

  void _onScroll() {
    if (!widget.isMember || !_hasMore || _loadingOlder || _loading) return;
    final position = _parentPosition;
    if (position == null || !position.hasContentDimensions) return;
    if (position.pixels >= position.maxScrollExtent - 200) {
      _loadOlderRoots();
    }
  }

  /// Each older page is a single live query anchored on the cursor, so
  /// likes/edits/deletes on older messages still update in real time.
  Future<void> _loadOlderRoots() async {
    final cursor = _cursor;
    if (cursor == null || _loadingOlder || !_hasMore || !widget.isMember) {
      return;
    }

    final generation = _generation;
    final firstPage = Completer<void>();

    setState(() => _loadingOlder = true);

    final sub = MessagesRecord.collection(widget.community.reference)
        .where('isReply', isEqualTo: false)
        .orderBy('created_at', descending: true)
        .startAfterDocument(cursor)
        .limit(_pageSize)
        .snapshots()
        .listen((snapshot) {
      if (!mounted || generation != _generation) return;
      final isFirst = !firstPage.isCompleted;
      _onOlderPageSnapshot(snapshot, isFirst: isFirst);
      if (isFirst) firstPage.complete();
    }, onError: (Object error) {
      if (!firstPage.isCompleted) firstPage.completeError(error);
    });
    _pageSubs.add(sub);

    try {
      await firstPage.future;
    } catch (_) {
      _hasMore = false;
    } finally {
      if (mounted && generation == _generation) {
        setState(() => _loadingOlder = false);
        _afterLayout();
      }
    }
  }

  void _onOlderPageSnapshot(QuerySnapshot snapshot, {required bool isFirst}) {
    if (isFirst) {
      _pagedBeyondLive = true;
      if (snapshot.docs.isEmpty) {
        _hasMore = false;
      } else {
        _cursor = snapshot.docs.last;
        _hasMore = snapshot.docs.length == _pageSize;
      }
    }

    final fresh = <MessagesRecord>[];
    for (final change in snapshot.docChanges) {
      final id = change.doc.id;
      if (change.type == DocumentChangeType.removed) {
        _olderRoots.remove(id);
        continue;
      }
      final record = MessagesRecord.fromSnapshot(change.doc);
      _olderRoots[id] = record;
      if (change.type == DocumentChangeType.added) fresh.add(record);
    }

    _listenRepliesFor(fresh);

    if (isFirst) {
      // The caller's setState (spinner off) renders this in the same frame.
      _rebuildRoots();
      _pruneCardCache();
    } else {
      _scheduleRebuild(rootsChanged: true);
    }
  }

  // ─── Send reply ───────────────────────────────────────────────────────────

  void _startReply(DocumentReference ref) {
    setState(() => _replyingTo = ref);
  }

  Future<void> _sendReply(MessagesRecord parent) async {
    final text = _replyController.text.trim();
    if (text.isEmpty || _sendingReply || currentUserReference == null) return;

    setState(() => _sendingReply = true);
    try {
      await MessagesRecord.createDoc(widget.community.reference).set({
        ...createMessagesRecordData(
          text: text,
          createdAt: getCurrentTimestamp,
          userRef: currentUserReference,
          replyMessage: parent.reference,
          isReply: true,
          communityRef: widget.community.reference,
        ),
        ...mapToFirestore({
          'message_seen_by': [currentUserReference],
        }),
      });
      _replyController.clear();
      if (mounted) setState(() => _replyingTo = null);
    } finally {
      if (mounted) setState(() => _sendingReply = false);
    }
  }

  // ─── Build ────────────────────────────────────────────────────────────────

  /// Returns the SAME widget instance for an unchanged message, so Flutter
  /// short-circuits the whole card subtree instead of rebuilding it every time
  /// anything in this widget calls setState.
  Widget _cardFor(MessagesRecord message,
      {bool isReply = false, int replyCount = 0}) {
    final id = message.reference.id;
    final cached = _cardCache[id];
    if (cached != null && identical(cached.record, message)) {
      return cached.widget;
    }

    final DocumentReference ref = message.reference;
    Widget card = _MessageCardItem(
      message: message,
      member: widget.member,
      community: widget.community,
      canInteract: widget.isMember,
      onReply:
          (!isReply && widget.isMember) ? () async => _startReply(ref) : null,
      replyCount: replyCount,
    );
    if (isReply) {
      card = Padding(
        padding: const EdgeInsets.only(left: 28.0),
        child: card,
      );
    }

    final keyed = KeyedSubtree(key: ValueKey<String>(id), child: card);
    _cardCache[id] = _CachedCard(message, keyed);
    return keyed;
  }

  Widget _buildThread(BuildContext context, MessagesRecord root) {
    final rootId = root.reference.id;
    final replies = _replies[rootId];
    final isReplying = _replyingTo == root.reference;

    // One RepaintBoundary per thread (not per card) keeps the layer count low.
    return RepaintBoundary(
      key: ValueKey<String>(rootId),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _cardFor(root, replyCount: replies?.length ?? 0),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 16.0),
        child: Center(
          child: LinearProgressIndicator(color: Color(0xFFFE99AB)),
        ),
      );
    }

    final roots = _roots;
    final rootCount = roots.length;
    if (rootCount == 0) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 28.0, horizontal: 24.0),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.chat_bubble_outline,
                size: 32.0,
                color: FlutterFlowTheme.of(context).secondaryText,
              ),
              const SizedBox(height: 8.0),
              Text(
                'no messages yet — start the conversation!',
                textAlign: TextAlign.center,
                style: FlutterFlowTheme.of(context).bodySmall.override(
                      fontFamily: FlutterFlowTheme.of(context).bodySmallFamily,
                      color: FlutterFlowTheme.of(context).secondaryText,
                      letterSpacing: 0.0,
                      useGoogleFonts:
                          !FlutterFlowTheme.of(context).bodySmallIsCustom,
                    ),
              ),
            ],
          ),
        ),
      );
    }

    return SizedBox(
      width: widget.width ?? double.infinity,
      child: ListView.builder(
        shrinkWrap: true,
        primary: false,
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.only(bottom: 8.0),
        // Nothing is ever disposed in a shrink-wrapped list, so keep-alive
        // wrappers are pure overhead; threads already have their own
        // RepaintBoundary.
        addAutomaticKeepAlives: false,
        addRepaintBoundaries: false,
        // +1 for the "load more" indicator while paging.
        itemCount: rootCount + (_loadingOlder ? 1 : 0),
        // Lets Flutter move existing thread elements when a new root is
        // inserted at the top instead of rebuilding every row below it.
        findChildIndexCallback: (key) {
          if (key is ValueKey<String>) return _rootIndex[key.value];
          return null;
        },
        itemBuilder: (context, index) {
          if (index >= rootCount) return _pagingSpinner;
          return _buildThread(context, roots[index]);
        },
      ),
    );
  }
}

class _CachedCard {
  const _CachedCard(this.record, this.widget);

  final MessagesRecord record;
  final Widget widget;
}

// ─── Private item wrapper ─────────────────────────────────────────────────────

class _MessageCardItem extends StatelessWidget {
  const _MessageCardItem({
    required this.message,
    required this.member,
    required this.community,
    required this.canInteract,
    this.onReply,
    this.replyCount = 0,
  });

  final MessagesRecord message;
  final MembersRecord? member;
  final CommunityRecord community;
  final bool canInteract;
  final Future<void> Function()? onReply;
  final int replyCount;

  @override
  Widget build(BuildContext context) {
    final isDeleted = message.text.contains('deleted a message');
    final isLiked = currentUserReference != null &&
        message.likedBy.contains(currentUserReference);

    return FutureBuilder<UserRecord>(
      future: message.userRef != null
          ? UserRecord.getDocumentOnce(message.userRef!)
          : null,
      builder: (context, snapshot) {
        final user = snapshot.data;
        final displayName = user?.displayName ?? '';
        final photoUrl = user?.displayImage ?? '';
        final initial =
            displayName.isNotEmpty ? displayName[0].toLowerCase() : '?';

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6.0),
          child: Container(
            padding: const EdgeInsets.all(14.0),
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).secondaryBackground,
              borderRadius: BorderRadius.circular(16.0),
              border: Border.all(
                color: const Color(0xFFE8E8E8),
                width: 1.0,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    ClipOval(
                      child: SizedBox(
                        width: 32.0,
                        height: 32.0,
                        child: photoUrl.isNotEmpty
                            ? ImageViewRadius(
                                width: 32.0,
                                height: 32.0,
                                imagePath: photoUrl,
                                topRight: 16.0,
                                bottomRight: 16.0,
                                bottomLeft: 16.0,
                                topLeft: 16.0,
                              )
                            : Container(
                                color: FlutterFlowTheme.of(context).alternate,
                                alignment: Alignment.center,
                                child: Text(
                                  initial,
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: FlutterFlowTheme.of(context)
                                            .bodyMediumFamily,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: 0.0,
                                        useGoogleFonts:
                                            !FlutterFlowTheme.of(context)
                                                .bodyMediumIsCustom,
                                      ),
                                ),
                              ),
                      ),
                    ),
                    const SizedBox(width: 10.0),
                    Expanded(
                      child: Row(
                        children: [
                          Flexible(
                            child: Text(
                              displayName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: FlutterFlowTheme.of(context)
                                        .bodyMediumFamily,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.0,
                                    useGoogleFonts:
                                        !FlutterFlowTheme.of(context)
                                            .bodyMediumIsCustom,
                                  ),
                            ),
                          ),
                          const SizedBox(width: 8.0),
                          Text(
                            dateTimeFormat('relative', message.createdAt),
                            style: FlutterFlowTheme.of(context)
                                .bodySmall
                                .override(
                                  fontFamily: FlutterFlowTheme.of(context)
                                      .bodySmallFamily,
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryText,
                                  letterSpacing: 0.0,
                                  useGoogleFonts: !FlutterFlowTheme.of(context)
                                      .bodySmallIsCustom,
                                ),
                          ),
                        ],
                      ),
                    ),
                    if (!isDeleted && canInteract)
                      InkWell(
                        onTap: () async {
                          if (user == null) return;
                          await showDialog(
                            context: context,
                            builder: (dialogContext) => Dialog(
                              elevation: 0,
                              insetPadding: EdgeInsets.zero,
                              backgroundColor: Colors.transparent,
                              alignment: AlignmentDirectional(0.0, 0.0)
                                  .resolve(Directionality.of(context)),
                              child: MessagereportWidget(
                                commentName: message.text,
                                reportuser: user,
                              ),
                            ),
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: Icon(
                            Icons.more_horiz,
                            size: 20.0,
                            color: FlutterFlowTheme.of(context).secondaryText,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 10.0),
                InkWell(
                  onTap: canInteract
                      ? () async {
                          context.pushNamed(
                            CommunityDiscussionsScreenWidget.routeName,
                            queryParameters: {
                              'community': serializeParam(
                                community,
                                ParamType.Document,
                              ),
                              'messageRef': serializeParam(
                                message.reference,
                                ParamType.DocumentReference,
                              ),
                            }.withoutNulls,
                            extra: <String, dynamic>{
                              'community': community,
                            },
                          );
                        }
                      : null,
                  child: Text(
                    message.text,
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily:
                              FlutterFlowTheme.of(context).bodyMediumFamily,
                          color: FlutterFlowTheme.of(context).primaryText,
                          letterSpacing: 0.0,
                          useGoogleFonts:
                              !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                        ),
                  ),
                ),
                if (!isDeleted && canInteract) ...[
                  const SizedBox(height: 10.0),
                  Row(
                    children: [
                      InkWell(
                        onTap: () async {
                          if (currentUserReference == null) return;
                          await message.reference.update({
                            'liked_by': isLiked
                                ? FieldValue.arrayRemove([currentUserReference])
                                : FieldValue.arrayUnion([currentUserReference]),
                          });
                        },
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              isLiked ? Icons.favorite : Icons.favorite_border,
                              size: 18.0,
                              color: isLiked
                                  ? FlutterFlowTheme.of(context).primary
                                  : FlutterFlowTheme.of(context).secondaryText,
                            ),
                            const SizedBox(width: 4.0),
                            Text(
                              '${message.likedBy.length}',
                              style: FlutterFlowTheme.of(context)
                                  .bodySmall
                                  .override(
                                    fontFamily: FlutterFlowTheme.of(context)
                                        .bodySmallFamily,
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryText,
                                    letterSpacing: 0.0,
                                    useGoogleFonts:
                                        !FlutterFlowTheme.of(context)
                                            .bodySmallIsCustom,
                                  ),
                            ),
                          ],
                        ),
                      ),
                      if (onReply != null) ...[
                        const SizedBox(width: 16.0),
                        InkWell(
                          onTap: () async {
                            context.pushNamed(
                              CommunityDiscussionsScreenWidget.routeName,
                              queryParameters: {
                                'communityRef': serializeParam(
                                  community.reference,
                                  ParamType.DocumentReference,
                                ),
                                'community': serializeParam(
                                  community,
                                  ParamType.Document,
                                ),
                                'messageRef': serializeParam(
                                  message.reference,
                                  ParamType.DocumentReference,
                                ),
                              }.withoutNulls,
                              extra: <String, dynamic>{
                                'community': community,
                              },
                            );
                          },
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.chat_bubble_outline,
                                size: 18.0,
                                color:
                                    FlutterFlowTheme.of(context).secondaryText,
                              ),
                              if (replyCount > 0) ...[
                                const SizedBox(width: 4.0),
                                Text(
                                  '$replyCount ${replyCount == 1 ? 'reply' : 'replies'}',
                                  style: FlutterFlowTheme.of(context)
                                      .bodySmall
                                      .override(
                                        fontFamily: FlutterFlowTheme.of(context)
                                            .bodySmallFamily,
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryText,
                                        letterSpacing: 0.0,
                                        useGoogleFonts:
                                            !FlutterFlowTheme.of(context)
                                                .bodySmallIsCustom,
                                      ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}

// ─── Reply Composer ───────────────────────────────────────────────────────────

class _ReplyComposer extends StatelessWidget {
  const _ReplyComposer({
    required this.controller,
    required this.sending,
    required this.onSend,
    required this.onClose,
  });

  final TextEditingController controller;
  final bool sending;
  final VoidCallback onSend;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: const Color(0x19FE99AB),
        borderRadius: BorderRadius.circular(20.0),
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(16.0, 12.0, 16.0, 12.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Reply',
                  style: theme.headlineSmall.override(
                    fontFamily: theme.headlineSmallFamily,
                    fontSize: 20.0,
                    letterSpacing: 0.0,
                    useGoogleFonts: !theme.headlineSmallIsCustom,
                  ),
                ),
                InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: onClose,
                  child: Icon(
                    Icons.close,
                    color: theme.secondaryText,
                    size: 24.0,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8.0),
            Container(
              decoration: BoxDecoration(
                color: theme.secondaryBackground,
                borderRadius: BorderRadius.circular(40.0),
                border: Border.all(
                  color: theme.alternate,
                  width: 2.0,
                ),
              ),
              child: Padding(
                padding:
                    const EdgeInsetsDirectional.fromSTEB(8.0, 3.0, 4.0, 3.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: controller,
                        textInputAction: TextInputAction.send,
                        onFieldSubmitted: (_) => onSend(),
                        autofocus: false,
                        obscureText: false,
                        decoration: InputDecoration(
                          isDense: true,
                          labelStyle: theme.labelMedium.override(
                            fontFamily: theme.labelMediumFamily,
                            letterSpacing: 0.0,
                            useGoogleFonts: !theme.labelMediumIsCustom,
                          ),
                          hintText: 'Write a reply...',
                          hintStyle: theme.labelMedium.override(
                            fontFamily: theme.labelMediumFamily,
                            letterSpacing: 0.0,
                            useGoogleFonts: !theme.labelMediumIsCustom,
                          ),
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          errorBorder: InputBorder.none,
                          focusedErrorBorder: InputBorder.none,
                        ),
                        style: theme.bodyMedium.override(
                          fontFamily: theme.bodyMediumFamily,
                          color: theme.secondaryText,
                          letterSpacing: 0.0,
                          useGoogleFonts: !theme.bodyMediumIsCustom,
                        ),
                        maxLines: 3,
                        minLines: 1,
                        cursorColor: theme.primaryText,
                        enableInteractiveSelection: true,
                      ),
                    ),
                    FlutterFlowIconButton(
                      borderRadius: 30.0,
                      buttonSize: 40.0,
                      fillColor: theme.primary,
                      icon: Icon(
                        Icons.send,
                        color: theme.primaryText,
                        size: 20.0,
                      ),
                      onPressed: sending ? null : onSend,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
