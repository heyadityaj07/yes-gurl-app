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

import 'package:intl/intl.dart';
import 'package:yes_gurl/auth/firebase_auth/auth_util.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_animate/flutter_animate.dart';

class ChatMessagesWidget extends StatefulWidget {
  const ChatMessagesWidget({
    super.key,
    this.width,
    this.height,
    required this.chatRef,
    required this.messageBox,
  });

  final double? width;
  final double? height;
  final DocumentReference chatRef;
  final Widget Function(ChatMessageRecord message) messageBox;

  @override
  State<ChatMessagesWidget> createState() => _ChatMessagesWidgetState();
}

class _ChatMessagesWidgetState extends State<ChatMessagesWidget> {
  final ScrollController _scrollController = ScrollController();

  /// pagination
  int _limit = 30;
  bool _isLoadingMore = false;
  DocumentSnapshot? _lastDocument;

  /// local messages cache
  List<ChatMessageRecord> _messages = [];

  @override
  void initState() {
    super.initState();

    _scrollController.addListener(_scrollListener);
    _loadMessages();
  }

  /// LOAD MESSAGES
  StreamSubscription? _messageSub;

  Future<void> _loadMessages({bool loadMore = false}) async {
    if (_isLoadingMore) return;

    setState(() {
      _isLoadingMore = true;
    });

    Query query = ChatMessageRecord.collection
        .where('chatRef', isEqualTo: widget.chatRef)
        .orderBy('text_time', descending: true)
        .limit(_limit);

    if (loadMore && _lastDocument != null) {
      query = query.startAfterDocument(_lastDocument!);
    }

    if (!loadMore) {
      _messageSub?.cancel();

      _messageSub = query.snapshots().listen((snapshot) async {
        if (snapshot.docs.isNotEmpty) {
          _lastDocument = snapshot.docs.last;

          final newMessages = snapshot.docs
              .map((doc) => ChatMessageRecord.fromSnapshot(doc))
              .toList();
          _messages = newMessages;
          await _markMessagesSeen(newMessages);

          setState(() {});
        }
      });
    } else {
      final snapshot = await query.get();

      if (snapshot.docs.isNotEmpty) {
        _lastDocument = snapshot.docs.last;

        final newMessages = snapshot.docs
            .map((doc) => ChatMessageRecord.fromSnapshot(doc))
            .toList();

        setState(() {
          _messages.addAll(newMessages);
        });
      }
    }

    setState(() {
      _isLoadingMore = false;
    });
  }

  /// SCROLL LISTENER (LOAD MORE)
  void _scrollListener() {
    if (_scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent - 100 &&
        !_isLoadingMore) {
      _loadMessages(loadMore: true);
    }
  }

  Future<void> _markMessagesSeen(List<ChatMessageRecord> messages) async {
    final messageUpdates = <Future<void>>[];

    for (final message in messages) {
      if (message.userRef != currentUserReference && message.isseen == false) {
        messageUpdates.add(
          message.reference.update({
            'isseen': true,
          }),
        );
      }
    }

    if (messageUpdates.isNotEmpty) {
      await Future.wait(messageUpdates);

      debugPrint('Seen messages: ${messageUpdates.length}');
    }

    // First attempt.
    await _markChatNotificationsSeen();

    // Retry because the latest notification may be created
    // slightly after the latest message.
    await Future.delayed(const Duration(milliseconds: 800));

    await _markChatNotificationsSeen();
  }

  Future<void> _markChatNotificationsSeen() async {
    if (currentUserReference == null) return;

    final notificationSnapshot = await FirebaseFirestore.instance
        .collection('notification')
        .where('chat', isEqualTo: widget.chatRef)
        .where('user', isEqualTo: currentUserReference)
        .where('notification_type', isEqualTo: 'chat')
        .where('seen', isEqualTo: false)
        .get();

    if (notificationSnapshot.docs.isEmpty) {
      return;
    }

    final batch = FirebaseFirestore.instance.batch();

    for (final notificationDoc in notificationSnapshot.docs) {
      batch.update(notificationDoc.reference, {
        'seen': true,
      });
    }

    await batch.commit();

    debugPrint(
      'Seen notifications: ${notificationSnapshot.docs.length}',
    );
  }
  // Future<void> _markMessagesSeen(List<ChatMessageRecord> messages) async {
  //   final updates = <Future>[];
  //   final batch = FirebaseFirestore.instance.batch();

  //   for (final message in messages) {
  //     if (message.userRef != currentUserReference && message.isseen == false) {
  //       updates.add(
  //         message.reference.update({
  //           'isseen': true,
  //         }),
  //       );

  //       // Find unseen notifications belonging to this chat and current user.
  //       final notificationSnapshot = await FirebaseFirestore.instance
  //           .collection('notification')
  //           .where('chat', isEqualTo: widget.chatRef)
  //           .where('user', isEqualTo: currentUserReference)
  //           .where('notification_type', isEqualTo: 'chat')
  //           .where('seen', isEqualTo: false)
  //           .get();

  //       // Mark matching notifications as seen.
  //       for (final notificationDoc in notificationSnapshot.docs) {
  //         batch.update(notificationDoc.reference, {
  //           'seen': true,
  //         });
  //       }

  //       await batch.commit();

  //       debugPrint(
  //         'seen notifications: ${notificationSnapshot.docs.length}',
  //       );
  //     }
  //   }

  //   if (updates.isNotEmpty) {
  //     await Future.wait(updates);
  //     print("Seen messages: ${updates.length}");
  //   }
  // }

  /// DATE HEADER TEXT
  String _getDateHeaderText(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final messageDate = DateTime(date.year, date.month, date.day);

    final difference = today.difference(messageDate).inDays;

    if (difference == 0) {
      return 'today';
    } else if (difference == 1) {
      return 'yesterday';
    } else if (difference < 7) {
      return DateFormat('EEEE').format(date).toLowerCase();
    } else if (date.year == now.year) {
      return DateFormat('MMMM d').format(date).toLowerCase();
    } else {
      return DateFormat('MMMM d, yyyy').format(date).toLowerCase();
    }
  }

  /// GROUP MESSAGES BY DATE
  Map<String, List<ChatMessageRecord>> _groupMessagesByDate(
      List<ChatMessageRecord> messages) {
    final sortedMessages = List.from(messages)
      ..sort((a, b) => b.textTime!.compareTo(a.textTime!));

    final Map<String, List<ChatMessageRecord>> groupedMessages = {};

    for (final message in sortedMessages) {
      final dateKey = DateFormat('yyyy-MM-dd').format(message.textTime!);

      groupedMessages.putIfAbsent(dateKey, () => []);
      groupedMessages[dateKey]!.add(message);
    }

    return groupedMessages;
  }

  @override
  Widget build(BuildContext context) {
    final groupedMessages = _groupMessagesByDate(_messages);

    final sortedDates = groupedMessages.keys.toList()
      ..sort((a, b) => b.compareTo(a));

    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: Column(
        children: [
          Expanded(
            child: ScrollConfiguration(
              behavior: const _NoScrollEffects(),
              child: ListView.builder(
                controller: _scrollController,
                reverse: true,
                physics: const ClampingScrollPhysics(),
                padding: const EdgeInsets.only(
                    bottom: 20, right: 16, left: 16, top: 12),
                itemCount: sortedDates.length,
                itemBuilder: (context, dateIndex) {
                  final dateKey = sortedDates[dateIndex];
                  final dateMessages = groupedMessages[dateKey]!;
                  final headerDate = DateTime.parse(dateKey);

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// DATE HEADER
                      Center(
                        child: Container(
                          margin: const EdgeInsets.symmetric(vertical: 16),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color:
                                FlutterFlowTheme.of(context).primaryBackground,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            _getDateHeaderText(headerDate),
                            style: TextStyle(
                              fontSize: 12,
                              color: FlutterFlowTheme.of(context).secondaryText,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ).animate().fade(
                            curve: Curves.easeInOut,
                            delay: 150.ms,
                            duration: 600.ms,
                            begin: 0.0,
                            end: 1.0,
                          ),

                      /// MESSAGES
                      ...() {
                        final ordered = dateMessages.reversed.toList();
                        return ordered.asMap().entries.map((entry) {
                          final msgIndex = entry.key;
                          final message = entry.value;
                          final isMe = currentUserReference != null &&
                              message.userRef == currentUserReference;
                          final nextMsg = msgIndex + 1 < ordered.length
                              ? ordered[msgIndex + 1]
                              : null;
                          final showTime = nextMsg == null ||
                              nextMsg.userRef != message.userRef;
                          final reactions = Map<String, dynamic>.from(
                              message.snapshotData['reactions'] ?? {});
                          final reactionUsers = Map<String, dynamic>.from(
                              message.snapshotData['reaction_users'] ?? {});

                          return Padding(
                            padding: EdgeInsets.only(
                              top: 2.0,
                              bottom: showTime ? 8.0 : 2.0,
                            ),
                            child: Align(
                              alignment: isMe
                                  ? Alignment.centerRight
                                  : Alignment.centerLeft,
                              child: Column(
                                crossAxisAlignment: isMe
                                    ? CrossAxisAlignment.end
                                    : CrossAxisAlignment.start,
                                children: [
                                  GestureDetector(
                                    onLongPress: () =>
                                        _showMessageOptions(message),
                                    child: widget
                                        .messageBox(message)
                                        .animate()
                                        .fade(
                                          curve: Curves.easeInOut,
                                          delay: (150 + msgIndex * 30).ms,
                                          duration: 600.ms,
                                          begin: 0.0,
                                          end: 1.0,
                                        ),
                                  ),
                                  if (reactions.isNotEmpty)
                                    _buildReactionPills(
                                        message, reactions, reactionUsers),
                                ],
                              ),
                            ),
                          );
                        }).toList();
                      }(),
                    ],
                  );
                },
              ),
            ),
          ),
          if (!FFAppState().seenChatTip)
            Padding(
              padding: const EdgeInsets.fromLTRB(12.0, 4.0, 12.0, 8.0),
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 14.0, vertical: 10.0),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(14.0),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.touch_app_outlined,
                      color: Colors.white,
                      size: 20.0,
                    ),
                    const SizedBox(width: 10.0),
                    const Expanded(
                      child: Text(
                        'tip: press and hold a message to reply, react, report or delete your own message',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12.0,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8.0),
                    InkWell(
                      onTap: () {
                        FFAppState().seenChatTip = true;
                        if (mounted) setState(() {});
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10.0, vertical: 5.0),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20.0),
                        ),
                        child: const Text(
                          'got it',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 12.0,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  static const List<String> _quickEmojis = [
    '\u2764\uFE0F',
    '\u{1F602}',
    '\u{1F64C}',
    '\u{1F44D}',
    '\u{1F62E}',
    '\u{1F622}',
  ];

  Future<void> _toggleReaction(ChatMessageRecord message, String emoji) async {
    final userRef = currentUserReference;
    if (userRef == null) return;

    final snap = await message.reference.get();
    final data = snap.data() as Map<String, dynamic>? ?? {};
    final reactions = Map<String, dynamic>.from(data['reactions'] ?? {});
    final reactionUsers =
        Map<String, dynamic>.from(data['reaction_users'] ?? {});

    final List<dynamic> usersForEmoji =
        List<dynamic>.from(reactionUsers[emoji] ?? []);
    final int currentCount = (reactions[emoji] as num?)?.toInt() ?? 0;

    final bool userHasReacted = usersForEmoji.any((u) =>
        u == userRef ||
        (u is DocumentReference && u.id == userRef.id) ||
        u == userRef.id ||
        u == userRef.path);

    if (userHasReacted) {
      usersForEmoji.removeWhere((u) =>
          u == userRef ||
          (u is DocumentReference && u.id == userRef.id) ||
          u == userRef.id ||
          u == userRef.path);
      final newCount = currentCount > 1 ? currentCount - 1 : 0;
      if (newCount == 0) {
        reactions.remove(emoji);
        reactionUsers.remove(emoji);
      } else {
        reactions[emoji] = newCount;
        reactionUsers[emoji] = usersForEmoji;
      }
    } else {
      for (final otherEmoji in reactionUsers.keys.toList()) {
        final otherUsers = List<dynamic>.from(reactionUsers[otherEmoji] ?? []);
        final beforeLen = otherUsers.length;
        otherUsers.removeWhere((u) =>
            u == userRef ||
            (u is DocumentReference && u.id == userRef.id) ||
            u == userRef.id ||
            u == userRef.path);
        if (otherUsers.length < beforeLen) {
          final otherCount = (reactions[otherEmoji] as num?)?.toInt() ?? 0;
          final updatedCount = otherCount > 1 ? otherCount - 1 : 0;
          if (updatedCount == 0) {
            reactions.remove(otherEmoji);
            reactionUsers.remove(otherEmoji);
          } else {
            reactions[otherEmoji] = updatedCount;
            reactionUsers[otherEmoji] = otherUsers;
          }
        }
      }
      usersForEmoji.add(userRef);
      reactions[emoji] = currentCount + 1;
      reactionUsers[emoji] = usersForEmoji;
    }

    try {
      await message.reference.update({
        'reactions': reactions,
        'reaction_users': reactionUsers,
      });
    } catch (e) {
      debugPrint('ChatMessagesWidget _toggleReaction error: $e');
    }
  }

  /// Interactive reaction pills row below a message bubble
  Widget _buildReactionPills(
    ChatMessageRecord message,
    Map<String, dynamic> reactions,
    Map<String, dynamic> reactionUsers,
  ) {
    final currentRef = currentUserReference;
    final currentUid = currentRef?.id;

    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Wrap(
        spacing: 6,
        runSpacing: 4,
        children: reactions.entries.map((entry) {
          final emoji = entry.key;
          final count = (entry.value as num).toInt();
          if (count <= 0) return const SizedBox.shrink();

          final usersList = List<dynamic>.from(reactionUsers[emoji] ?? []);
          final userHasReacted = currentRef != null &&
              usersList.any((u) =>
                  u == currentRef ||
                  (u is DocumentReference && u.id == currentUid) ||
                  u == currentUid ||
                  u == currentRef.path);

          return GestureDetector(
            onTap: () => _toggleReaction(message, emoji),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: userHasReacted ? const Color(0xFFFFDCE3) : Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: userHasReacted
                      ? const Color(0xFFFE99AB)
                      : const Color(0xFFFFE0E6),
                  width: 1.2,
                ),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x0C000000),
                    blurRadius: 4,
                    offset: Offset(0, 1),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(emoji, style: const TextStyle(fontSize: 13)),
                  const SizedBox(width: 4),
                  Text(
                    count.toString(),
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.bold,
                      color: userHasReacted
                          ? const Color(0xFFDC6874)
                          : FlutterFlowTheme.of(context).secondaryText,
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  void _showMessageOptions(ChatMessageRecord message) {
    if (!FFAppState().seenChatTip) {
      FFAppState().seenChatTip = true;
      if (mounted) setState(() {});
    }
    final isMe =
        currentUserReference != null && message.userRef == currentUserReference;

    showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.35),
      builder: (ctx) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 28),
        child: Material(
          color: FlutterFlowTheme.of(context).secondaryBackground,
          borderRadius: BorderRadius.circular(20),
          clipBehavior: Clip.antiAlias,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).primaryBackground,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: _quickEmojis.map((emoji) {
                      return GestureDetector(
                        onTap: () {
                          Navigator.of(ctx).pop();
                          _toggleReaction(message, emoji);
                        },
                        child: Text(
                          emoji,
                          style: const TextStyle(fontSize: 24),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 12),
                if (isMe)
                  ListTile(
                    leading: Icon(
                      Icons.delete_outlined,
                      color: FlutterFlowTheme.of(context).error,
                      size: 22,
                    ),
                    title: Text(
                      'delete',
                      style: TextStyle(
                        color: FlutterFlowTheme.of(context).primaryText,
                        fontWeight: FontWeight.w500,
                        fontSize: 15.0,
                      ),
                    ),
                    onTap: () async {
                      Navigator.of(ctx).pop();
                      await message.reference.delete();
                    },
                  ),
                if (!isMe)
                  ListTile(
                    leading: Icon(
                      Icons.flag_outlined,
                      color: FlutterFlowTheme.of(context).primaryText,
                      size: 22,
                    ),
                    title: Text(
                      'report',
                      style: TextStyle(
                        color: FlutterFlowTheme.of(context).primaryText,
                        fontWeight: FontWeight.w500,
                        fontSize: 15.0,
                      ),
                    ),
                    onTap: () => Navigator.of(ctx).pop(),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _messageSub?.cancel();
    super.dispose();
  }
}

/// REMOVE SCROLL GLOW
class _NoScrollEffects extends ScrollBehavior {
  const _NoScrollEffects();

  @override
  Widget buildOverscrollIndicator(
      BuildContext context, Widget child, ScrollableDetails details) {
    return child;
  }

  @override
  ScrollPhysics getScrollPhysics(BuildContext context) {
    return const ClampingScrollPhysics();
  }
}
