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

import 'package:flutter/material.dart';

import 'dart:async';
import '/auth/firebase_auth/auth_util.dart';
import '/club/feature_card/feature_card_widget.dart';
import '/club/loyalty_card/loyalty_card_widget.dart';
import '/club/wait_list/wait_list_widget.dart';
import '/index.dart';

class BabesClubCardsWidget extends StatefulWidget {
  const BabesClubCardsWidget({
    super.key,
    this.width,
    this.height,
  });

  final double? width;
  final double? height;

  @override
  State<BabesClubCardsWidget> createState() => _BabesClubCardsWidgetState();
}

typedef BabesClubContentWidget = BabesClubCardsWidget;

class _BabesClubCardsWidgetState extends State<BabesClubCardsWidget>
    with SingleTickerProviderStateMixin {
  bool _isLoading = true;

  ClubFeaturesRecord? _clubFeatures;
  ChatMessagesRecord? _latestChatMessage;
  PerksRecord? _perks;
  PollsRecord? _poll;
  OnlineEventsRecord? _event;

  StreamSubscription<List<ChatMessagesRecord>>? _chatSubscription;
  StreamSubscription<List<ClubFeaturesRecord>>? _featuresSubscription;

  late AnimationController _animController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 450),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animController,
        curve: Curves.easeOutCubic,
      ),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0.0, 0.06),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _animController,
        curve: Curves.easeOutCubic,
      ),
    );

    _loadAllData();
  }

  Future<void> _loadAllData() async {
    try {
      final results = await Future.wait([
        queryClubFeaturesRecordOnce(singleRecord: true)
            .then((s) => s.firstOrNull)
            .catchError((e) {
          debugPrint('Error fetching club features: $e');
          return null;
        }),
        queryChatMessagesRecordOnce(
          queryBuilder: (q) => q.orderBy('created_at', descending: true),
          singleRecord: true,
        ).then((s) => s.firstOrNull).catchError((e) {
          debugPrint('Error fetching chat messages: $e');
          return null;
        }),
        queryPerksRecordOnce(
          queryBuilder: (q) => q.where(
            'expiry_date',
            isGreaterThanOrEqualTo: getCurrentTimestamp,
          ),
          singleRecord: true,
        ).then((s) => s.firstOrNull).catchError((e) {
          debugPrint('Error fetching perks: $e');
          return null;
        }),
        queryPollsRecordOnce(
          queryBuilder: (q) => q.where(
            'active',
            isEqualTo: true,
          ),
          singleRecord: true,
        ).then((s) => s.firstOrNull).catchError((e) {
          debugPrint('Error fetching polls: $e');
          return null;
        }),
        queryOnlineEventsRecordOnce(
          queryBuilder: (q) => q.where(
            'starts_at',
            isGreaterThanOrEqualTo: getCurrentTimestamp,
          ),
          singleRecord: true,
        ).then((s) => s.firstOrNull).catchError((e) {
          debugPrint('Error fetching online events: $e');
          return null;
        }),
      ]);

      if (!mounted) return;

      setState(() {
        _clubFeatures = results[0] as ClubFeaturesRecord?;
        _latestChatMessage = results[1] as ChatMessagesRecord?;
        _perks = results[2] as PerksRecord?;
        _poll = results[3] as PollsRecord?;
        _event = results[4] as OnlineEventsRecord?;
        _isLoading = false;
      });

      _animController.forward();
      _setupListeners();
    } catch (e) {
      debugPrint('Error in _loadAllData: $e');
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
        _animController.forward();
      }
    }
  }

  void _setupListeners() {
    _chatSubscription = queryChatMessagesRecord(
      queryBuilder: (q) => q.orderBy('created_at', descending: true),
      singleRecord: true,
    ).listen((list) {
      if (!mounted) return;
      final newMsg = list.firstOrNull;
      if (newMsg != _latestChatMessage) {
        setState(() {
          _latestChatMessage = newMsg;
        });
      }
    });

    _featuresSubscription = queryClubFeaturesRecord(
      singleRecord: true,
    ).listen((list) {
      if (!mounted) return;
      final newFeatures = list.firstOrNull;
      if (newFeatures != _clubFeatures) {
        setState(() {
          _clubFeatures = newFeatures;
        });
      }
    });
  }

  @override
  void dispose() {
    _chatSubscription?.cancel();
    _featuresSubscription?.cancel();
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(
        child: LinearProgressIndicator(
          color: Color(0xFFFE99AB),
        ),
      );
    }

    final hasUnreadChat = _latestChatMessage != null &&
        _latestChatMessage!.deletedBy == null &&
        !_latestChatMessage!.messageSeenBy.contains(currentUserReference);

    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Wrap(
                spacing: 16.0,
                runSpacing: 24.0,
                alignment: WrapAlignment.start,
                crossAxisAlignment: WrapCrossAlignment.start,
                direction: Axis.horizontal,
                runAlignment: WrapAlignment.start,
                verticalDirection: VerticalDirection.down,
                clipBehavior: Clip.none,
                children: [
                  // 1. Community Chat
                  InkWell(
                    splashColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: () async {
                      logFirebaseEvent('BABES_CLUB_PAGE_FeatureCard_ON_TAP');
                      logFirebaseEvent('FeatureCard_navigate_to');
                      context.pushNamed(BabesClubChatScreenWidget.routeName);
                    },
                    child: FeatureCardWidget(
                      icon: Icon(
                        Icons.groups_rounded,
                        color: FlutterFlowTheme.of(context).primary,
                        size: 22.0,
                      ),
                      hasDot: hasUnreadChat,
                      title: 'community chat',
                      subtitle: 'chat with your babes',
                      status: '',
                    ),
                  ),

                  // 2. Discounts and perks
                  if (_perks != null)
                    InkWell(
                      splashColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () async {
                        logFirebaseEvent('BABES_CLUB_PAGE_FeatureCard_ON_TAP');
                        logFirebaseEvent('FeatureCard_navigate_to');
                        context.pushNamed(DiscountPerkWidget.routeName);
                      },
                      child: FeatureCardWidget(
                        icon: Icon(
                          Icons.local_offer_rounded,
                          color: FlutterFlowTheme.of(context).primary,
                          size: 22.0,
                        ),
                        hasDot: false,
                        title: 'discounts and perks',
                        subtitle: 'exclusive offers',
                        status: '',
                        statusColor: const Color(0x00000000),
                      ),
                    ),

                  // 3. Free events
                  if (_event != null)
                    InkWell(
                      splashColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () async {
                        logFirebaseEvent('BABES_CLUB_PAGE_FeatureCard_ON_TAP');
                        logFirebaseEvent('FeatureCard_navigate_to');
                        context.pushNamed(EventWidget.routeName);
                      },
                      child: FeatureCardWidget(
                        icon: Icon(
                          Icons.event_available_rounded,
                          color: FlutterFlowTheme.of(context).primary,
                          size: 22.0,
                        ),
                        hasDot: false,
                        title: 'free events',
                        subtitle: 'join & connect',
                        status: '',
                        statusColor: const Color(0x00000000),
                      ),
                    ),

                  // 4. Have your say (poll)
                  if (_poll != null)
                    InkWell(
                      splashColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () async {
                        logFirebaseEvent('BABES_CLUB_PAGE_FeatureCard_ON_TAP');
                        logFirebaseEvent('FeatureCard_navigate_to');
                        context.pushNamed(PollScreenWidget.routeName);
                      },
                      child: FeatureCardWidget(
                        icon: Icon(
                          Icons.auto_awesome_rounded,
                          color: FlutterFlowTheme.of(context).primary,
                          size: 22.0,
                        ),
                        hasDot: false,
                        title: 'have your say',
                        subtitle: 'vote & shape the future',
                        status: '',
                        statusColor: const Color(0x00000000),
                      ),
                    ),

                  // 5. Ask the founders
                  if (_clubFeatures?.sessions ?? true)
                    InkWell(
                      splashColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () async {
                        logFirebaseEvent('BABES_CLUB_PAGE_FeatureCard_ON_TAP');
                        logFirebaseEvent('FeatureCard_navigate_to');
                        context.pushNamed(BookSessionWidget.routeName);
                      },
                      child: FeatureCardWidget(
                        icon: Icon(
                          Icons.video_chat_rounded,
                          color: FlutterFlowTheme.of(context).primary,
                          size: 22.0,
                        ),
                        hasDot: false,
                        title: 'ask the founders',
                        subtitle: 'book a session',
                        status: 'open',
                        statusColor: FlutterFlowTheme.of(context).success,
                      ),
                    ),

                  // 6. Friendship spotlight
                  if (_clubFeatures?.spotlight ?? true)
                    InkWell(
                      splashColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () async {
                        logFirebaseEvent('BABES_CLUB_PAGE_FeatureCard_ON_TAP');
                        logFirebaseEvent('FeatureCard_navigate_to');
                        context.pushNamed(FriendshipSpotlightWidget.routeName);
                      },
                      child: FeatureCardWidget(
                        icon: Icon(
                          Icons.auto_stories_rounded,
                          color: FlutterFlowTheme.of(context).primary,
                          size: 22.0,
                        ),
                        hasDot: false,
                        title: 'friendship spotlight',
                        subtitle: 'friendship starter pack',
                        status: '',
                        statusColor: const Color(0x00000000),
                      ),
                    ),

                  // 7. Loyalty rewards
                  Builder(
                    builder: (dialogContext) => InkWell(
                      splashColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () async {
                        logFirebaseEvent('BABES_CLUB_PAGE_FeatureCard_ON_TAP');
                        logFirebaseEvent('FeatureCard_alert_dialog');
                        await showDialog(
                          context: dialogContext,
                          builder: (dialogBuilderContext) {
                            return Dialog(
                              elevation: 0,
                              insetPadding: EdgeInsets.zero,
                              backgroundColor: Colors.transparent,
                              alignment: const AlignmentDirectional(0.0, 0.0)
                                  .resolve(Directionality.of(dialogContext)),
                              child: GestureDetector(
                                onTap: () {
                                  FocusScope.of(dialogBuilderContext).unfocus();
                                  FocusManager.instance.primaryFocus?.unfocus();
                                },
                                child: const LoyaltyCardWidget(),
                              ),
                            );
                          },
                        );
                      },
                      child: FeatureCardWidget(
                        icon: Icon(
                          Icons.card_giftcard,
                          color: FlutterFlowTheme.of(context).primary,
                          size: 22.0,
                        ),
                        hasDot: false,
                        title: 'loyalty rewards',
                        subtitle: 'every 5th event free',
                        status: '',
                        statusColor: const Color(0x00000000),
                      ),
                    ),
                  ),

                  // 8. Babes Club 2.0
                  Builder(
                    builder: (dialogContext) => InkWell(
                      splashColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () async {
                        logFirebaseEvent('BABES_CLUB_PAGE_FeatureCard_ON_TAP');
                        logFirebaseEvent('FeatureCard_alert_dialog');
                        await showDialog(
                          context: dialogContext,
                          builder: (dialogBuilderContext) {
                            return Dialog(
                              elevation: 0,
                              insetPadding: EdgeInsets.zero,
                              backgroundColor: Colors.transparent,
                              alignment: const AlignmentDirectional(0.0, 0.0)
                                  .resolve(Directionality.of(dialogContext)),
                              child: GestureDetector(
                                onTap: () {
                                  FocusScope.of(dialogBuilderContext).unfocus();
                                  FocusManager.instance.primaryFocus?.unfocus();
                                },
                                child: const WaitListWidget(),
                              ),
                            );
                          },
                        );
                      },
                      child: FeatureCardWidget(
                        icon: Icon(
                          Icons.girl,
                          color: FlutterFlowTheme.of(context).primary,
                          size: 22.0,
                        ),
                        hasDot: false,
                        title: 'babes club 2.0',
                        subtitle: 'check this out',
                        status: '',
                        statusColor: const Color(0x00000000),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
