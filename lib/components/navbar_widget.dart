import '/auth/base_auth_user_provider.dart';
import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/empty_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:async';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/flutter_flow/revenue_cat_util.dart' as revenue_cat;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'navbar_model.dart';
export 'navbar_model.dart';

class NavbarWidget extends StatefulWidget {
  const NavbarWidget({
    super.key,
    required this.index,
  });

  final int? index;

  @override
  State<NavbarWidget> createState() => _NavbarWidgetState();
}

class _NavbarWidgetState extends State<NavbarWidget> {
  late NavbarModel _model;

  late StreamSubscription<bool> _keyboardVisibilitySubscription;
  bool _isKeyboardVisible = false;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => NavbarModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('NAVBAR_COMP_navbar_ON_INIT_STATE');
      logFirebaseEvent('navbar_custom_action');
      _model.haslinkup = await actions.hasUnreadLinkUpComments(
        currentUserReference!,
      );
      logFirebaseEvent('navbar_custom_action');
      _model.hascommunity = await actions.hasUnreadCommunity(
        currentUserReference!,
      );
      logFirebaseEvent('navbar_update_component_state');
      _model.linkup = _model.haslinkup!;
      _model.community = _model.hascommunity!;
      safeSetState(() {});
    });

    if (!isWeb) {
      _keyboardVisibilitySubscription =
          KeyboardVisibilityController().onChange.listen((bool visible) {
        safeSetState(() {
          _isKeyboardVisible = visible;
        });
      });
    }

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    if (!isWeb) {
      _keyboardVisibilitySubscription.cancel();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Visibility(
      visible: !(isWeb
          ? MediaQuery.viewInsetsOf(context).bottom > 0
          : _isKeyboardVisible),
      child: Container(
        width: MediaQuery.sizeOf(context).width * 1.0,
        height: 60.0,
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).secondaryBackground,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: InkWell(
                splashColor: Colors.transparent,
                focusColor: Colors.transparent,
                hoverColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () async {
                  logFirebaseEvent('NAVBAR_COMP_Column_9j57yzgj_ON_TAP');
                  if (widget!.index != 1) {
                    logFirebaseEvent('Column_navigate_to');

                    context.goNamed(PotentialConnectionsWidget.routeName);
                  }
                },
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    InkWell(
                      splashColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () async {
                        logFirebaseEvent('NAVBAR_COMP_Stack_x5ld27h1_ON_TAP');
                        logFirebaseEvent('Stack_navigate_to');

                        context.goNamed(
                          PotentialConnectionsWidget.routeName,
                          extra: <String, dynamic>{
                            '__transition_info__': TransitionInfo(
                              hasTransition: true,
                              transitionType: PageTransitionType.fade,
                              duration: Duration(milliseconds: 0),
                            ),
                          },
                        );
                      },
                      child: Container(
                        width: 26.0,
                        child: Stack(
                          children: [
                            Icon(
                              Icons.favorite,
                              color: widget!.index == 1
                                  ? FlutterFlowTheme.of(context).primary
                                  : FlutterFlowTheme.of(context).secondaryText,
                              size: 24.0,
                            ),
                            if (valueOrDefault<bool>(
                                    currentUserDocument?.potentialProfileRead,
                                    false) ==
                                true)
                              Align(
                                alignment: AlignmentDirectional(1.0, -1.0),
                                child: AuthUserStreamWidget(
                                  builder: (context) => Container(
                                    width: 10.0,
                                    height: 10.0,
                                    decoration: BoxDecoration(
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      shape: BoxShape.circle,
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
              ),
            ),
            Expanded(
              child: InkWell(
                splashColor: Colors.transparent,
                focusColor: Colors.transparent,
                hoverColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () async {
                  logFirebaseEvent('NAVBAR_COMP_Column_m21pd0m9_ON_TAP');
                  if (widget!.index != 2) {
                    logFirebaseEvent('Column_navigate_to');

                    context.goNamed(ChatWidget.routeName);
                  }
                },
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    InkWell(
                      splashColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () async {
                        logFirebaseEvent('NAVBAR_COMP_Stack_rsurkdjd_ON_TAP');
                        logFirebaseEvent('Stack_navigate_to');

                        context.goNamed(ChatWidget.routeName);
                      },
                      child: Container(
                        width: 26.0,
                        child: Stack(
                          children: [
                            Icon(
                              Icons.chat_rounded,
                              color: widget!.index == 2
                                  ? FlutterFlowTheme.of(context).primary
                                  : FlutterFlowTheme.of(context).secondaryText,
                              size: 24.0,
                            ),
                            if ((FFAppState().chatseen == false) &&
                                loggedIn &&
                                (currentUserReference != null))
                              Align(
                                alignment: AlignmentDirectional(1.0, -1.0),
                                child: StreamBuilder<List<ChatRecord>>(
                                  stream: queryChatRecord(
                                    queryBuilder: (chatRecord) => chatRecord
                                        .where(Filter.or(
                                          Filter(
                                            'userA',
                                            isEqualTo: currentUserReference,
                                          ),
                                          Filter(
                                            'userB',
                                            isEqualTo: currentUserReference,
                                          ),
                                        ))
                                        .orderBy('lastmessage_time',
                                            descending: true),
                                  ),
                                  builder: (context, snapshot) {
                                    // Customize what your widget looks like when it's loading.
                                    if (!snapshot.hasData) {
                                      return EmptyWidget();
                                    }
                                    List<ChatRecord> containerChatRecordList =
                                        snapshot.data!;

                                    return Container(
                                      width: 10.0,
                                      height: 10.0,
                                      decoration: BoxDecoration(),
                                      child: StreamBuilder<
                                          List<ChatMessageRecord>>(
                                        stream: queryChatMessageRecord(
                                          queryBuilder: (chatMessageRecord) =>
                                              chatMessageRecord
                                                  .whereIn(
                                                      'chatRef',
                                                      containerChatRecordList
                                                          .map((e) =>
                                                              e.reference)
                                                          .toList())
                                                  .where(
                                                    'isseen',
                                                    isEqualTo: false,
                                                  )
                                                  .where(
                                                    'recieverRef',
                                                    isEqualTo:
                                                        currentUserReference,
                                                  ),
                                        ),
                                        builder: (context, snapshot) {
                                          // Customize what your widget looks like when it's loading.
                                          if (!snapshot.hasData) {
                                            return EmptyWidget();
                                          }
                                          List<ChatMessageRecord>
                                              containerChatMessageRecordList =
                                              snapshot.data!;

                                          return Container(
                                            width: 10.0,
                                            height: 10.0,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.rectangle,
                                            ),
                                            child: Visibility(
                                              visible: (functions
                                                          .unseenfunctioncount(
                                                              containerChatMessageRecordList
                                                                  .toList()) !=
                                                      0) ||
                                                  (containerChatRecordList
                                                      .where((e) =>
                                                          (e
                                                                  .isRequested ==
                                                              true) &&
                                                          (e.userB ==
                                                              currentUserReference) &&
                                                          !(e.blockBy
                                                              .isNotEmpty) &&
                                                          !e.blockBy.contains(
                                                              e.userA) &&
                                                          !(currentUserDocument
                                                                      ?.blockedUsers
                                                                      ?.toList() ??
                                                                  [])
                                                              .contains(
                                                                  e.userA))
                                                      .toList()
                                                      .isNotEmpty),
                                              child: AuthUserStreamWidget(
                                                builder: (context) => Container(
                                                  width: 10.0,
                                                  height: 10.0,
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primary,
                                                    shape: BoxShape.circle,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    );
                                  },
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (false)
              Expanded(
                child: InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    logFirebaseEvent('NAVBAR_COMP_Column_07dr6uu5_ON_TAP');
                    if (widget!.index != 3) {
                      logFirebaseEvent('Column_navigate_to');

                      context.goNamed(LinkUpWidget.routeName);
                    }
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          logFirebaseEvent('NAVBAR_COMP_Stack_e6b9db82_ON_TAP');
                          logFirebaseEvent('Stack_navigate_to');

                          context.goNamed(LinkUpWidget.routeName);
                        },
                        child: Container(
                          width: 26.0,
                          child: Stack(
                            children: [
                              FaIcon(
                                FaIconData(const IconData(
                                    /* solidCalendarAlt */ 0xf073,
                                    fontFamily: 'FontAwesomeSolid',
                                    fontPackage: 'font_awesome_flutter')),
                                color: widget!.index == 3
                                    ? FlutterFlowTheme.of(context).primary
                                    : FlutterFlowTheme.of(context)
                                        .secondaryText,
                                size: 22.0,
                              ),
                              if (_model.linkup && (widget!.index != 3))
                                Align(
                                  alignment: AlignmentDirectional(1.0, -1.0),
                                  child: Container(
                                    width: 10.0,
                                    height: 10.0,
                                    decoration: BoxDecoration(
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            Expanded(
              child: InkWell(
                splashColor: Colors.transparent,
                focusColor: Colors.transparent,
                hoverColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () async {
                  logFirebaseEvent('NAVBAR_COMP_Column_tt6azid4_ON_TAP');
                  if (widget!.index != 4) {
                    logFirebaseEvent('Column_navigate_to');

                    context.goNamed(CommunitiesWidget.routeName);
                  }
                },
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    InkWell(
                      splashColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () async {
                        logFirebaseEvent('NAVBAR_COMP_Stack_bt315hfc_ON_TAP');
                        logFirebaseEvent('Stack_navigate_to');

                        context.goNamed(CommunitiesWidget.routeName);
                      },
                      child: Container(
                        width: 26.0,
                        child: Stack(
                          children: [
                            Icon(
                              Icons.group,
                              color: widget!.index == 6
                                  ? FlutterFlowTheme.of(context).primary
                                  : FlutterFlowTheme.of(context).secondaryText,
                              size: 24.0,
                            ),
                            if (_model.community && (widget!.index != 6))
                              Align(
                                alignment: AlignmentDirectional(1.0, -1.0),
                                child: Container(
                                  width: 10.0,
                                  height: 10.0,
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context).primary,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: InkWell(
                splashColor: Colors.transparent,
                focusColor: Colors.transparent,
                hoverColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () async {
                  logFirebaseEvent('NAVBAR_COMP_Column_q2cl1khq_ON_TAP');
                  if (valueOrDefault<bool>(
                          currentUserDocument?.isSubscriptionActive, false) ||
                      revenue_cat.hasActiveSubscription) {
                    logFirebaseEvent('Column_navigate_to');

                    context.goNamed(BabesClubWidget.routeName);
                  } else {
                    logFirebaseEvent('Column_custom_action');
                    await actions.syncUserSubscriptionAndClubStatus();
                    if (valueOrDefault<bool>(
                            currentUserDocument?.isSubscriptionActive, false) ||
                        revenue_cat.hasActiveSubscription) {
                      logFirebaseEvent('Column_navigate_to');

                      context.goNamed(BabesClubWidget.routeName);
                    } else {
                      logFirebaseEvent('Column_navigate_to');

                      context.pushNamed(JoinClubWidget.routeName);
                    }
                  }
                },
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 26.0,
                      child: Stack(
                        children: [
                          Icon(
                            Icons.star_rounded,
                            color: widget!.index == 5
                                ? FlutterFlowTheme.of(context).primary
                                : FlutterFlowTheme.of(context).secondaryText,
                            size: 24.0,
                          ),
                          Align(
                            alignment: AlignmentDirectional(1.0, -1.0),
                            child: Container(
                              width: 10.0,
                              height: 10.0,
                              decoration: BoxDecoration(
                                color: Colors.transparent,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (false)
              Expanded(
                child: InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    logFirebaseEvent('NAVBAR_COMP_Column_iki84mie_ON_TAP');
                    if (widget!.index != 6) {
                      logFirebaseEvent('Column_navigate_to');

                      context.goNamed(
                        ProfileWidget.routeName,
                        extra: <String, dynamic>{
                          '__transition_info__': TransitionInfo(
                            hasTransition: true,
                            transitionType: PageTransitionType.fade,
                            duration: Duration(milliseconds: 0),
                          ),
                        },
                      );
                    }
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          logFirebaseEvent('NAVBAR_COMP_Stack_qztpnm7k_ON_TAP');
                          logFirebaseEvent('Stack_navigate_to');

                          context.goNamed(ProfileWidget.routeName);
                        },
                        child: Container(
                          width: 26.0,
                          child: Stack(
                            children: [
                              Icon(
                                Icons.person_rounded,
                                color: widget!.index == 4
                                    ? FlutterFlowTheme.of(context).primary
                                    : FlutterFlowTheme.of(context)
                                        .secondaryText,
                                size: 24.0,
                              ),
                              if ((valueOrDefault<bool>(
                                          currentUserDocument?.isInterestPass,
                                          false) !=
                                      true) ||
                                  (valueOrDefault<bool>(
                                          currentUserDocument?.isPromptPass,
                                          false) !=
                                      true))
                                Align(
                                  alignment: AlignmentDirectional(1.0, -1.0),
                                  child: AuthUserStreamWidget(
                                    builder: (context) => Container(
                                      width: 10.0,
                                      height: 10.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        shape: BoxShape.circle,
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
                ),
              ),
          ],
        ),
      ),
    );
  }
}
