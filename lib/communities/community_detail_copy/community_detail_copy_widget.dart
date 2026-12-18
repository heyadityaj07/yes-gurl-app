import '/auth/base_auth_user_provider.dart';
import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/push_notifications/push_notifications_util.dart';
import '/backend/schema/enums/enums.dart';
import '/chat/pausealert/pausealert_widget.dart';
import '/communities/community_option/community_option_widget.dart';
import '/communities/confirmation_dialogue/confirmation_dialogue_widget.dart';
import '/communities/delete_community/delete_community_widget.dart';
import '/components/empty_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/link_up/community_report/community_report_widget.dart';
import '/link_up/link_up_message/link_up_message_widget.dart';
import 'dart:async';
import 'dart:math';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/index.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'community_detail_copy_model.dart';
export 'community_detail_copy_model.dart';

class CommunityDetailCopyWidget extends StatefulWidget {
  const CommunityDetailCopyWidget({
    super.key,
    required this.communityRef,
  });

  final DocumentReference? communityRef;

  static String routeName = 'communityDetailCopy';
  static String routePath = '/communityDetailCopy';

  @override
  State<CommunityDetailCopyWidget> createState() =>
      _CommunityDetailCopyWidgetState();
}

class _CommunityDetailCopyWidgetState extends State<CommunityDetailCopyWidget>
    with TickerProviderStateMixin {
  late CommunityDetailCopyModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CommunityDetailCopyModel());

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'communityDetailCopy'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('COMMUNITY_DETAIL_COPY_communityDetailCop');
      logFirebaseEvent('communityDetailCopy_custom_action');
      unawaited(
        () async {
          await actions.logScreenView(
            getCurrentRoute(context) == '/'
                ? (loggedIn == true ? '/splashScreen' : '/login')
                : getCurrentRoute(context),
          );
        }(),
      );
      logFirebaseEvent('communityDetailCopy_custom_action');
      unawaited(
        () async {
          await actions.getCommunityMessage(
            widget!.communityRef!,
            currentUserReference,
          );
        }(),
      );
    });

    _model.leaveComponentTextController ??= TextEditingController();
    _model.leaveComponentFocusNode ??= FocusNode();

    animationsMap.addAll({
      'containerOnPageLoadAnimation1': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 100.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
      'containerOnPageLoadAnimation2': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 200.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
      'containerOnPageLoadAnimation3': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 200.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
      'containerOnPageLoadAnimation4': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 200.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
      'columnOnPageLoadAnimation1': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 140.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
      'columnOnPageLoadAnimation2': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 180.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
      'columnOnPageLoadAnimation3': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 220.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
      'containerOnPageLoadAnimation5': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 300.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
      'buttonOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.bounceOut,
            delay: 1000.0.ms,
            duration: 300.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<CommunityRecord>(
      stream: CommunityRecord.getDocument(widget!.communityRef!),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
            body: EmptyWidget(),
          );
        }

        final communityDetailCopyCommunityRecord = snapshot.data!;

        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
            floatingActionButton: Visibility(
              visible: (_model.scrollingColumnScrollOffset != 0.0) && false,
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 40.0),
                child: FloatingActionButton(
                  onPressed: () async {
                    logFirebaseEvent(
                        'COMMUNITY_DETAIL_COPY_FloatingActionButt');
                    logFirebaseEvent('FloatingActionButton_scroll_to');
                    await _model.scrollingColumnScrollController?.animateTo(
                      0,
                      duration: Duration(milliseconds: 100),
                      curve: Curves.ease,
                    );
                  },
                  backgroundColor: FlutterFlowTheme.of(context).primary,
                  elevation: 8.0,
                  child: Icon(
                    Icons.arrow_upward_sharp,
                    color: FlutterFlowTheme.of(context).info,
                    size: 24.0,
                  ),
                ),
              ),
            ),
            appBar: AppBar(
              backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
              automaticallyImplyLeading: false,
              leading: FlutterFlowIconButton(
                borderRadius: 8.0,
                buttonSize: 40.0,
                fillColor: Color(0x00FE99AB),
                icon: Icon(
                  Icons.arrow_back_ios_rounded,
                  color: FlutterFlowTheme.of(context).primaryText,
                  size: 24.0,
                ),
                onPressed: () async {
                  logFirebaseEvent('COMMUNITY_DETAIL_COPY_arrow_back_ios_rou');
                  logFirebaseEvent('IconButton_navigate_back');
                  context.safePop();
                },
              ),
              title: Text(
                'yes gurl',
                style: FlutterFlowTheme.of(context).displaySmall.override(
                      fontFamily:
                          FlutterFlowTheme.of(context).displaySmallFamily,
                      fontSize: 25.0,
                      letterSpacing: 0.0,
                      useGoogleFonts:
                          !FlutterFlowTheme.of(context).displaySmallIsCustom,
                    ),
              ),
              actions: [],
              centerTitle: true,
              elevation: 0.0,
            ),
            body: SafeArea(
              top: true,
              child: StreamBuilder<List<MembersRecord>>(
                stream: queryMembersRecord(
                  parent: widget!.communityRef,
                  queryBuilder: (membersRecord) => membersRecord.where(
                    'user_ref',
                    isEqualTo: currentUserReference,
                  ),
                  singleRecord: true,
                ),
                builder: (context, snapshot) {
                  // Customize what your widget looks like when it's loading.
                  if (!snapshot.hasData) {
                    return Center(
                      child: LinearProgressIndicator(
                        color: Color(0xFFFE99AB),
                      ),
                    );
                  }
                  List<MembersRecord> parentColumnMembersRecordList =
                      snapshot.data!;
                  final parentColumnMembersRecord =
                      parentColumnMembersRecordList.isNotEmpty
                          ? parentColumnMembersRecordList.first
                          : null;

                  return Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Expanded(
                        child: NotificationListener<ScrollMetricsNotification>(
                          onNotification: (notification) {
                            if (notification.depth == 0 &&
                                (_model.scrollingColumnScrollOffset !=
                                        notification.metrics.pixels ||
                                    _model.scrollingColumnScrollMaxExtent !=
                                        notification.metrics.maxScrollExtent)) {
                              _model.scrollingColumnScrollOffset =
                                  notification.metrics.pixels;
                              _model.scrollingColumnScrollMaxExtent =
                                  notification.metrics.maxScrollExtent;
                              _model.scrollingColumnScrollOffsetLastRebuilt =
                                  _model.scrollingColumnScrollOffset;
                              safeSetState(() {});
                            }
                            return false;
                          },
                          child: NotificationListener<ScrollNotification>(
                            onNotification: (notification) {
                              if (notification is ScrollUpdateNotification &&
                                  notification.depth == 0) {
                                _model.scrollingColumnScrollOffset =
                                    notification.metrics.pixels;
                                _model.scrollingColumnScrollMaxExtent =
                                    notification.metrics.maxScrollExtent;
                                if ((_model.scrollingColumnScrollOffset -
                                            _model
                                                .scrollingColumnScrollOffsetLastRebuilt)
                                        .abs() >=
                                    120.0) {
                                  _model.scrollingColumnScrollOffsetLastRebuilt =
                                      _model.scrollingColumnScrollOffset;
                                  safeSetState(() {});
                                }
                              }
                              if (notification is ScrollEndNotification &&
                                  notification.depth == 0) {
                                _model.scrollingColumnScrollOffset =
                                    notification.metrics.pixels;
                                _model.scrollingColumnScrollMaxExtent =
                                    notification.metrics.maxScrollExtent;
                                _model.scrollingColumnScrollOffsetLastRebuilt =
                                    _model.scrollingColumnScrollOffset;
                                safeSetState(() {});
                              }
                              return false;
                            },
                            child: ListView(
                              padding: EdgeInsets.zero,
                              scrollDirection: Axis.vertical,
                              children: [
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      16.0, 12.0, 16.0, 0.0),
                                  child: Container(
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                      borderRadius: BorderRadius.circular(0.0),
                                    ),
                                    child: Stack(
                                      children: [
                                        Container(
                                          width: double.infinity,
                                          height: 230.0,
                                          child: custom_widgets.ImageView(
                                            width: double.infinity,
                                            height: 230.0,
                                            imagePath:
                                                communityDetailCopyCommunityRecord
                                                    .communityImage,
                                          ),
                                        ).animateOnPageLoad(animationsMap[
                                            'containerOnPageLoadAnimation1']!),
                                        if (communityDetailCopyCommunityRecord
                                                .createdBy ==
                                            currentUserReference)
                                          Align(
                                            alignment:
                                                AlignmentDirectional(1.0, -1.0),
                                            child: Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      0.0, 70.0, 16.0, 0.0),
                                              child: InkWell(
                                                splashColor: Colors.transparent,
                                                focusColor: Colors.transparent,
                                                hoverColor: Colors.transparent,
                                                highlightColor:
                                                    Colors.transparent,
                                                onTap: () async {
                                                  logFirebaseEvent(
                                                      'COMMUNITY_DETAIL_COPY_Container_fnz6nnnl');
                                                  logFirebaseEvent(
                                                      'Container_bottom_sheet');
                                                  await showModalBottomSheet(
                                                    isScrollControlled: true,
                                                    backgroundColor:
                                                        Color(0x22000000),
                                                    barrierColor:
                                                        Color(0x20000000),
                                                    useSafeArea: true,
                                                    context: context,
                                                    builder: (context) {
                                                      return GestureDetector(
                                                        onTap: () {
                                                          FocusScope.of(context)
                                                              .unfocus();
                                                          FocusManager.instance
                                                              .primaryFocus
                                                              ?.unfocus();
                                                        },
                                                        child: Padding(
                                                          padding: MediaQuery
                                                              .viewInsetsOf(
                                                                  context),
                                                          child:
                                                              DeleteCommunityWidget(
                                                            community: widget!
                                                                .communityRef,
                                                          ),
                                                        ),
                                                      );
                                                    },
                                                  ).then((value) =>
                                                      safeSetState(() {}));
                                                },
                                                child: Container(
                                                  width: 35.0,
                                                  height: 35.0,
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .error,
                                                    shape: BoxShape.circle,
                                                  ),
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsets.all(2.0),
                                                    child: Icon(
                                                      Icons.delete_sharp,
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primaryText,
                                                      size: 24.0,
                                                    ),
                                                  ),
                                                ),
                                              ).animateOnPageLoad(animationsMap[
                                                  'containerOnPageLoadAnimation2']!),
                                            ),
                                          ),
                                        if (parentColumnMembersRecord != null)
                                          Align(
                                            alignment:
                                                AlignmentDirectional(1.0, -1.0),
                                            child: Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      0.0, 16.0, 16.0, 0.0),
                                              child: InkWell(
                                                splashColor: Colors.transparent,
                                                focusColor: Colors.transparent,
                                                hoverColor: Colors.transparent,
                                                highlightColor:
                                                    Colors.transparent,
                                                onTap: () async {
                                                  logFirebaseEvent(
                                                      'COMMUNITY_DETAIL_COPY_Container_vyj374lr');
                                                  logFirebaseEvent(
                                                      'Container_navigate_to');

                                                  context.pushNamed(
                                                    ShareCommunityWidget
                                                        .routeName,
                                                    queryParameters: {
                                                      'community':
                                                          serializeParam(
                                                        widget!.communityRef,
                                                        ParamType
                                                            .DocumentReference,
                                                      ),
                                                    }.withoutNulls,
                                                  );
                                                },
                                                child: Container(
                                                  width: 35.0,
                                                  height: 35.0,
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primary,
                                                    shape: BoxShape.circle,
                                                  ),
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsets.all(2.0),
                                                    child: Icon(
                                                      Icons.share_sharp,
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primaryText,
                                                      size: 24.0,
                                                    ),
                                                  ),
                                                ),
                                              ).animateOnPageLoad(animationsMap[
                                                  'containerOnPageLoadAnimation3']!),
                                            ),
                                          ),
                                        if (communityDetailCopyCommunityRecord
                                                .createdBy ==
                                            currentUserReference)
                                          Align(
                                            alignment:
                                                AlignmentDirectional(1.0, -1.0),
                                            child: Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      0.0, 140.0, 16.0, 0.0),
                                              child: InkWell(
                                                splashColor: Colors.transparent,
                                                focusColor: Colors.transparent,
                                                hoverColor: Colors.transparent,
                                                highlightColor:
                                                    Colors.transparent,
                                                onTap: () async {
                                                  logFirebaseEvent(
                                                      'COMMUNITY_DETAIL_COPY_Container_nj9uj7e3');
                                                  logFirebaseEvent(
                                                      'Container_navigate_to');

                                                  context.pushNamed(
                                                    CommunitiesEditWidget
                                                        .routeName,
                                                    queryParameters: {
                                                      'community':
                                                          serializeParam(
                                                        communityDetailCopyCommunityRecord,
                                                        ParamType.Document,
                                                      ),
                                                    }.withoutNulls,
                                                    extra: <String, dynamic>{
                                                      'community':
                                                          communityDetailCopyCommunityRecord,
                                                    },
                                                  );
                                                },
                                                child: Container(
                                                  width: 35.0,
                                                  height: 35.0,
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .secondary,
                                                    shape: BoxShape.circle,
                                                  ),
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsets.all(2.0),
                                                    child: Icon(
                                                      Icons.edit_sharp,
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primaryText,
                                                      size: 24.0,
                                                    ),
                                                  ),
                                                ),
                                              ).animateOnPageLoad(animationsMap[
                                                  'containerOnPageLoadAnimation4']!),
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      16.0, 10.0, 16.0, 20.0),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Expanded(
                                            child: Text(
                                              communityDetailCopyCommunityRecord
                                                  .name,
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .headlineSmall
                                                      .override(
                                                        fontFamily:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .headlineSmallFamily,
                                                        letterSpacing: 0.0,
                                                        useGoogleFonts:
                                                            !FlutterFlowTheme
                                                                    .of(context)
                                                                .headlineSmallIsCustom,
                                                      ),
                                            ),
                                          ),
                                          Align(
                                            alignment:
                                                AlignmentDirectional(0.0, 0.0),
                                            child: Builder(
                                              builder: (context) =>
                                                  FlutterFlowIconButton(
                                                borderColor: Colors.transparent,
                                                borderRadius: 20.0,
                                                buttonSize: 40.0,
                                                icon: Icon(
                                                  Icons.more_vert_rounded,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primaryText,
                                                  size: 24.0,
                                                ),
                                                onPressed: () async {
                                                  logFirebaseEvent(
                                                      'COMMUNITY_DETAIL_COPY_more_vert_rounded_');
                                                  logFirebaseEvent(
                                                      'IconButton_alert_dialog');
                                                  await showDialog(
                                                    context: context,
                                                    builder: (dialogContext) {
                                                      return Dialog(
                                                        elevation: 0,
                                                        insetPadding:
                                                            EdgeInsets.zero,
                                                        backgroundColor:
                                                            Colors.transparent,
                                                        alignment:
                                                            AlignmentDirectional(
                                                                    0.0, 0.0)
                                                                .resolve(
                                                                    Directionality.of(
                                                                        context)),
                                                        child: GestureDetector(
                                                          onTap: () {
                                                            FocusScope.of(
                                                                    dialogContext)
                                                                .unfocus();
                                                            FocusManager
                                                                .instance
                                                                .primaryFocus
                                                                ?.unfocus();
                                                          },
                                                          child:
                                                              CommunityOptionWidget(
                                                            member: (parentColumnMembersRecord !=
                                                                    null) &&
                                                                (communityDetailCopyCommunityRecord
                                                                        .createdBy !=
                                                                    currentUserReference),
                                                            memberDoc:
                                                                parentColumnMembersRecord,
                                                          ),
                                                        ),
                                                      );
                                                    },
                                                  ).then((value) =>
                                                      safeSetState(() => _model
                                                              .communityOption =
                                                          value));

                                                  if (_model.communityOption ==
                                                      'about') {
                                                    logFirebaseEvent(
                                                        'IconButton_alert_dialog');
                                                    await showDialog(
                                                      context: context,
                                                      builder: (dialogContext) {
                                                        return Dialog(
                                                          elevation: 0,
                                                          insetPadding:
                                                              EdgeInsets.zero,
                                                          backgroundColor:
                                                              Colors
                                                                  .transparent,
                                                          alignment: AlignmentDirectional(
                                                                  0.0, 0.0)
                                                              .resolve(
                                                                  Directionality.of(
                                                                      context)),
                                                          child:
                                                              GestureDetector(
                                                            onTap: () {
                                                              FocusScope.of(
                                                                      dialogContext)
                                                                  .unfocus();
                                                              FocusManager
                                                                  .instance
                                                                  .primaryFocus
                                                                  ?.unfocus();
                                                            },
                                                            child:
                                                                LinkUpMessageWidget(
                                                              description:
                                                                  communityDetailCopyCommunityRecord
                                                                      .description,
                                                              title: 'about',
                                                            ),
                                                          ),
                                                        );
                                                      },
                                                    );
                                                  } else if (_model
                                                          .communityOption ==
                                                      'report') {
                                                    logFirebaseEvent(
                                                        'IconButton_alert_dialog');
                                                    await showDialog(
                                                      context: context,
                                                      builder: (dialogContext) {
                                                        return Dialog(
                                                          elevation: 0,
                                                          insetPadding:
                                                              EdgeInsets.zero,
                                                          backgroundColor:
                                                              Colors
                                                                  .transparent,
                                                          alignment: AlignmentDirectional(
                                                                  0.0, 0.0)
                                                              .resolve(
                                                                  Directionality.of(
                                                                      context)),
                                                          child:
                                                              GestureDetector(
                                                            onTap: () {
                                                              FocusScope.of(
                                                                      dialogContext)
                                                                  .unfocus();
                                                              FocusManager
                                                                  .instance
                                                                  .primaryFocus
                                                                  ?.unfocus();
                                                            },
                                                            child:
                                                                CommunityReportWidget(
                                                              eventdoc: widget!
                                                                  .communityRef!,
                                                              name:
                                                                  communityDetailCopyCommunityRecord
                                                                      .name,
                                                            ),
                                                          ),
                                                        );
                                                      },
                                                    );
                                                  } else if (_model
                                                          .communityOption ==
                                                      'leave') {
                                                    logFirebaseEvent(
                                                        'IconButton_alert_dialog');
                                                    await showDialog(
                                                      context: context,
                                                      builder: (dialogContext) {
                                                        return Dialog(
                                                          elevation: 0,
                                                          insetPadding:
                                                              EdgeInsets.zero,
                                                          backgroundColor:
                                                              Colors
                                                                  .transparent,
                                                          alignment: AlignmentDirectional(
                                                                  0.0, 0.0)
                                                              .resolve(
                                                                  Directionality.of(
                                                                      context)),
                                                          child:
                                                              GestureDetector(
                                                            onTap: () {
                                                              FocusScope.of(
                                                                      dialogContext)
                                                                  .unfocus();
                                                              FocusManager
                                                                  .instance
                                                                  .primaryFocus
                                                                  ?.unfocus();
                                                            },
                                                            child:
                                                                ConfirmationDialogueWidget(
                                                              title: 'leave?',
                                                              message:
                                                                  'Are you sure you want to leave this community?',
                                                              buttonText:
                                                                  'leave',
                                                              action: () async {
                                                                logFirebaseEvent(
                                                                    '_backend_call');
                                                                await parentColumnMembersRecord!
                                                                    .reference
                                                                    .delete();
                                                                logFirebaseEvent(
                                                                    '_navigate_to');

                                                                context.goNamed(
                                                                    CommunitiesWidget
                                                                        .routeName);
                                                              },
                                                            ),
                                                          ),
                                                        );
                                                      },
                                                    );
                                                  } else if (_model
                                                          .communityOption ==
                                                      'disable') {
                                                    logFirebaseEvent(
                                                        'IconButton_alert_dialog');
                                                    await showDialog(
                                                      context: context,
                                                      builder: (dialogContext) {
                                                        return Dialog(
                                                          elevation: 0,
                                                          insetPadding:
                                                              EdgeInsets.zero,
                                                          backgroundColor:
                                                              Colors
                                                                  .transparent,
                                                          alignment: AlignmentDirectional(
                                                                  0.0, 0.0)
                                                              .resolve(
                                                                  Directionality.of(
                                                                      context)),
                                                          child:
                                                              GestureDetector(
                                                            onTap: () {
                                                              FocusScope.of(
                                                                      dialogContext)
                                                                  .unfocus();
                                                              FocusManager
                                                                  .instance
                                                                  .primaryFocus
                                                                  ?.unfocus();
                                                            },
                                                            child:
                                                                ConfirmationDialogueWidget(
                                                              title:
                                                                  'disable notification?',
                                                              message:
                                                                  'Are you sure you want to disable notifications for this community?',
                                                              buttonText:
                                                                  'disable',
                                                              action: () async {
                                                                logFirebaseEvent(
                                                                    '_backend_call');

                                                                await parentColumnMembersRecord!
                                                                    .reference
                                                                    .update(
                                                                        createMembersRecordData(
                                                                  notificationsEnabled:
                                                                      false,
                                                                ));
                                                              },
                                                            ),
                                                          ),
                                                        );
                                                      },
                                                    );
                                                  } else if (_model
                                                          .communityOption ==
                                                      'enable') {
                                                    logFirebaseEvent(
                                                        'IconButton_alert_dialog');
                                                    await showDialog(
                                                      context: context,
                                                      builder: (dialogContext) {
                                                        return Dialog(
                                                          elevation: 0,
                                                          insetPadding:
                                                              EdgeInsets.zero,
                                                          backgroundColor:
                                                              Colors
                                                                  .transparent,
                                                          alignment: AlignmentDirectional(
                                                                  0.0, 0.0)
                                                              .resolve(
                                                                  Directionality.of(
                                                                      context)),
                                                          child:
                                                              GestureDetector(
                                                            onTap: () {
                                                              FocusScope.of(
                                                                      dialogContext)
                                                                  .unfocus();
                                                              FocusManager
                                                                  .instance
                                                                  .primaryFocus
                                                                  ?.unfocus();
                                                            },
                                                            child:
                                                                ConfirmationDialogueWidget(
                                                              title:
                                                                  'enable notification?',
                                                              message:
                                                                  'Are you sure you want to enable notifications for this community?',
                                                              buttonText:
                                                                  'enable',
                                                              action: () async {
                                                                logFirebaseEvent(
                                                                    '_backend_call');

                                                                await parentColumnMembersRecord!
                                                                    .reference
                                                                    .update(
                                                                        createMembersRecordData(
                                                                  notificationsEnabled:
                                                                      true,
                                                                ));
                                                              },
                                                            ),
                                                          ),
                                                        );
                                                      },
                                                    );
                                                  }

                                                  safeSetState(() {});
                                                },
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ).animateOnPageLoad(animationsMap[
                                      'columnOnPageLoadAnimation1']!),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      16.0, 10.0, 16.0, 10.0),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 0.0, 10.0),
                                        child: SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          controller: _model.rowController1,
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: [
                                              if (communityDetailCopyCommunityRecord
                                                      .createdBy ==
                                                  currentUserReference)
                                                Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Icon(
                                                      Icons.star_sharp,
                                                      color: Color(0xFFFE99AB),
                                                      size: 24.0,
                                                    ),
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  10.0,
                                                                  0.0,
                                                                  10.0,
                                                                  0.0),
                                                      child: Text(
                                                        'host',
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .override(
                                                                  fontFamily: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMediumFamily,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  useGoogleFonts:
                                                                      !FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMediumIsCustom,
                                                                ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              if ((communityDetailCopyCommunityRecord
                                                          .createdBy !=
                                                      currentUserReference) &&
                                                  (parentColumnMembersRecord !=
                                                      null))
                                                Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Icon(
                                                      Icons.verified_rounded,
                                                      color: Color(0xFFFE99AB),
                                                      size: 24.0,
                                                    ),
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  10.0,
                                                                  0.0,
                                                                  10.0,
                                                                  0.0),
                                                      child: Text(
                                                        'member',
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .override(
                                                                  fontFamily: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMediumFamily,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  useGoogleFonts:
                                                                      !FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMediumIsCustom,
                                                                ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              if (communityDetailCopyCommunityRecord
                                                      .communityType ==
                                                  CommunityType.open)
                                                Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Icon(
                                                      Icons.public_sharp,
                                                      color: Color(0xFFFE99AB),
                                                      size: 24.0,
                                                    ),
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  10.0,
                                                                  0.0,
                                                                  10.0,
                                                                  0.0),
                                                      child: Text(
                                                        'open',
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .override(
                                                                  fontFamily: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMediumFamily,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  useGoogleFonts:
                                                                      !FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMediumIsCustom,
                                                                ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              if (communityDetailCopyCommunityRecord
                                                      .communityType ==
                                                  CommunityType.closed)
                                                Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Icon(
                                                      Icons.lock,
                                                      color: Color(0xFFFE99AB),
                                                      size: 24.0,
                                                    ),
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  10.0,
                                                                  0.0,
                                                                  10.0,
                                                                  0.0),
                                                      child: Text(
                                                        'closed',
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .override(
                                                                  fontFamily: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMediumFamily,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  useGoogleFonts:
                                                                      !FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMediumIsCustom,
                                                                ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              if (communityDetailCopyCommunityRecord
                                                      .communityType ==
                                                  CommunityType.invite)
                                                Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Icon(
                                                      Icons.link,
                                                      color: Color(0xFFFE99AB),
                                                      size: 24.0,
                                                    ),
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  10.0,
                                                                  0.0,
                                                                  10.0,
                                                                  0.0),
                                                      child: Text(
                                                        'invite only',
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .override(
                                                                  fontFamily: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMediumFamily,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  useGoogleFonts:
                                                                      !FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMediumIsCustom,
                                                                ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              Icon(
                                                Icons.groups_sharp,
                                                color: Color(0xFFFE99AB),
                                                size: 24.0,
                                              ),
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        10.0, 0.0, 10.0, 0.0),
                                                child: Text(
                                                  '${valueOrDefault<String>(
                                                    communityDetailCopyCommunityRecord
                                                        .members
                                                        .toString(),
                                                    '0',
                                                  )} members',
                                                  style:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .override(
                                                            fontFamily:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMediumFamily,
                                                            letterSpacing: 0.0,
                                                            useGoogleFonts:
                                                                !FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMediumIsCustom,
                                                          ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ).animateOnPageLoad(animationsMap[
                                      'columnOnPageLoadAnimation2']!),
                                ),
                                Divider(
                                  height: 12.0,
                                  thickness: 1.0,
                                  color: FlutterFlowTheme.of(context).alternate,
                                ),
                                Column(
                                  mainAxisSize: MainAxisSize.max,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          16.0, 12.0, 16.0, 12.0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            '${valueOrDefault<String>(
                                              communityDetailCopyCommunityRecord
                                                  .members
                                                  .toString(),
                                              '0',
                                            )} members',
                                            style: FlutterFlowTheme.of(context)
                                                .headlineSmall
                                                .override(
                                                  fontFamily:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .headlineSmallFamily,
                                                  fontSize: 20.0,
                                                  letterSpacing: 0.0,
                                                  useGoogleFonts:
                                                      !FlutterFlowTheme.of(
                                                              context)
                                                          .headlineSmallIsCustom,
                                                ),
                                          ),
                                          if ((communityDetailCopyCommunityRecord
                                                      .members >
                                                  5) ||
                                              (communityDetailCopyCommunityRecord
                                                      .createdBy ==
                                                  currentUserReference))
                                            InkWell(
                                              splashColor: Colors.transparent,
                                              focusColor: Colors.transparent,
                                              hoverColor: Colors.transparent,
                                              highlightColor:
                                                  Colors.transparent,
                                              onTap: () async {
                                                logFirebaseEvent(
                                                    'COMMUNITY_DETAIL_COPY_Text_msrp0gxd_ON_T');
                                                logFirebaseEvent(
                                                    'Text_navigate_to');

                                                context.pushNamed(
                                                  MembersWidget.routeName,
                                                  queryParameters: {
                                                    'community': serializeParam(
                                                      communityDetailCopyCommunityRecord,
                                                      ParamType.Document,
                                                    ),
                                                  }.withoutNulls,
                                                  extra: <String, dynamic>{
                                                    'community':
                                                        communityDetailCopyCommunityRecord,
                                                  },
                                                );
                                              },
                                              child: Text(
                                                'view all',
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .bodyMedium
                                                    .override(
                                                      fontFamily:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMediumFamily,
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primary,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      useGoogleFonts:
                                                          !FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMediumIsCustom,
                                                    ),
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                    SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      controller: _model.rowController2,
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Column(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              FutureBuilder<UserRecord>(
                                                future: UserRecord.getDocumentOnce(
                                                    communityDetailCopyCommunityRecord
                                                        .createdBy!),
                                                builder: (context, snapshot) {
                                                  // Customize what your widget looks like when it's loading.
                                                  if (!snapshot.hasData) {
                                                    return Center(
                                                      child: SizedBox(
                                                        width: 50,
                                                        height: 50,
                                                        child:
                                                            CircularProgressIndicator(
                                                          valueColor:
                                                              AlwaysStoppedAnimation<
                                                                  Color>(
                                                            Colors.transparent,
                                                          ),
                                                        ),
                                                      ),
                                                    );
                                                  }

                                                  final containerUserRecord =
                                                      snapshot.data!;

                                                  return Container(
                                                    width: 70.0,
                                                    height: 70.0,
                                                    decoration: BoxDecoration(
                                                      shape: BoxShape.circle,
                                                    ),
                                                    child: Builder(
                                                      builder: (context) =>
                                                          InkWell(
                                                        splashColor:
                                                            Colors.transparent,
                                                        focusColor:
                                                            Colors.transparent,
                                                        hoverColor:
                                                            Colors.transparent,
                                                        highlightColor:
                                                            Colors.transparent,
                                                        onTap: () async {
                                                          logFirebaseEvent(
                                                              'COMMUNITY_DETAIL_COPY_Container_lj226tbj');
                                                          if (containerUserRecord
                                                              .isDeactivated) {
                                                            logFirebaseEvent(
                                                                'ImageViewRadius_alert_dialog');
                                                            await showDialog(
                                                              context: context,
                                                              builder:
                                                                  (dialogContext) {
                                                                return Dialog(
                                                                  elevation: 0,
                                                                  insetPadding:
                                                                      EdgeInsets
                                                                          .zero,
                                                                  backgroundColor:
                                                                      Colors
                                                                          .transparent,
                                                                  alignment: AlignmentDirectional(
                                                                          0.0,
                                                                          0.0)
                                                                      .resolve(
                                                                          Directionality.of(
                                                                              context)),
                                                                  child:
                                                                      GestureDetector(
                                                                    onTap: () {
                                                                      FocusScope.of(
                                                                              dialogContext)
                                                                          .unfocus();
                                                                      FocusManager
                                                                          .instance
                                                                          .primaryFocus
                                                                          ?.unfocus();
                                                                    },
                                                                    child:
                                                                        PausealertWidget(
                                                                      name: containerUserRecord
                                                                          .displayName,
                                                                    ),
                                                                  ),
                                                                );
                                                              },
                                                            );
                                                          } else {
                                                            logFirebaseEvent(
                                                                'ImageViewRadius_navigate_to');

                                                            context.pushNamed(
                                                              PotentialMatchesProfileWidget
                                                                  .routeName,
                                                              queryParameters: {
                                                                'userRef':
                                                                    serializeParam(
                                                                  containerUserRecord
                                                                      .reference,
                                                                  ParamType
                                                                      .DocumentReference,
                                                                ),
                                                                'throughUserProfile':
                                                                    serializeParam(
                                                                  'yes',
                                                                  ParamType
                                                                      .String,
                                                                ),
                                                              }.withoutNulls,
                                                            );
                                                          }
                                                        },
                                                        child: Container(
                                                          width: 70.0,
                                                          height: 60.0,
                                                          child: custom_widgets
                                                              .ImageViewRadius(
                                                            width: 70.0,
                                                            height: 60.0,
                                                            imagePath:
                                                                containerUserRecord
                                                                    .displayImage,
                                                            topRight: 999.0,
                                                            bottomRight: 999.0,
                                                            bottomLeft: 999.0,
                                                            topLeft: 999.0,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  );
                                                },
                                              ),
                                              Align(
                                                alignment: AlignmentDirectional(
                                                    1.0, -1.0),
                                                child: FFButtonWidget(
                                                  onPressed: () {
                                                    print('Button pressed ...');
                                                  },
                                                  text: 'host',
                                                  options: FFButtonOptions(
                                                    height: 20.0,
                                                    padding:
                                                        EdgeInsets.all(0.0),
                                                    iconPadding:
                                                        EdgeInsets.all(0.0),
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primary,
                                                    textStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .titleSmall
                                                            .override(
                                                              fontFamily:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmallFamily,
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .primaryText,
                                                              fontSize: 10.0,
                                                              letterSpacing:
                                                                  0.0,
                                                              useGoogleFonts:
                                                                  !FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmallIsCustom,
                                                            ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            40.0),
                                                  ),
                                                  showLoadingIndicator: false,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    16.0, 0.0, 16.0, 12.0),
                                            child: FutureBuilder<
                                                List<MembersRecord>>(
                                              future: _model.communityMembers(
                                                uniqueQueryKey:
                                                    communityDetailCopyCommunityRecord
                                                        .reference.id,
                                                requestFn: () =>
                                                    queryMembersRecordOnce(
                                                  parent: widget!.communityRef,
                                                  queryBuilder:
                                                      (membersRecord) =>
                                                          membersRecord.orderBy(
                                                              'joined_at',
                                                              descending: true),
                                                  limit: 4,
                                                ),
                                              ),
                                              builder: (context, snapshot) {
                                                // Customize what your widget looks like when it's loading.
                                                if (!snapshot.hasData) {
                                                  return EmptyWidget();
                                                }
                                                List<MembersRecord>
                                                    rowMembersRecordList =
                                                    snapshot.data!;

                                                return Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  crossAxisAlignment:
                                                      (FFCrossAxisAlignment
                                                              .start)
                                                          .flutterValue,
                                                  textBaseline:
                                                      TextBaseline.alphabetic,
                                                  children: List.generate(
                                                      rowMembersRecordList
                                                          .length, (rowIndex) {
                                                    final rowMembersRecord =
                                                        rowMembersRecordList[
                                                            rowIndex];
                                                    return Visibility(
                                                      visible:
                                                          communityDetailCopyCommunityRecord
                                                                  .createdBy !=
                                                              rowMembersRecord
                                                                  .userRef,
                                                      child: StreamBuilder<
                                                          UserRecord>(
                                                        stream: UserRecord
                                                            .getDocument(
                                                                rowMembersRecord
                                                                    .userRef!),
                                                        builder: (context,
                                                            snapshot) {
                                                          // Customize what your widget looks like when it's loading.
                                                          if (!snapshot
                                                              .hasData) {
                                                            return Center(
                                                              child: SizedBox(
                                                                width: 50,
                                                                height: 50,
                                                                child:
                                                                    CircularProgressIndicator(
                                                                  valueColor:
                                                                      AlwaysStoppedAnimation<
                                                                          Color>(
                                                                    Colors
                                                                        .transparent,
                                                                  ),
                                                                ),
                                                              ),
                                                            );
                                                          }

                                                          final containerUserRecord =
                                                              snapshot.data!;

                                                          return Container(
                                                            width: 70.0,
                                                            height: 70.0,
                                                            decoration:
                                                                BoxDecoration(
                                                              shape: BoxShape
                                                                  .circle,
                                                            ),
                                                            child: Builder(
                                                              builder:
                                                                  (context) =>
                                                                      InkWell(
                                                                splashColor: Colors
                                                                    .transparent,
                                                                focusColor: Colors
                                                                    .transparent,
                                                                hoverColor: Colors
                                                                    .transparent,
                                                                highlightColor:
                                                                    Colors
                                                                        .transparent,
                                                                onTap:
                                                                    () async {
                                                                  logFirebaseEvent(
                                                                      'COMMUNITY_DETAIL_COPY_Container_388l7w9v');
                                                                  if (containerUserRecord
                                                                      .isDeactivated) {
                                                                    logFirebaseEvent(
                                                                        'ImageViewRadius_alert_dialog');
                                                                    await showDialog(
                                                                      context:
                                                                          context,
                                                                      builder:
                                                                          (dialogContext) {
                                                                        return Dialog(
                                                                          elevation:
                                                                              0,
                                                                          insetPadding:
                                                                              EdgeInsets.zero,
                                                                          backgroundColor:
                                                                              Colors.transparent,
                                                                          alignment:
                                                                              AlignmentDirectional(0.0, 0.0).resolve(Directionality.of(context)),
                                                                          child:
                                                                              GestureDetector(
                                                                            onTap:
                                                                                () {
                                                                              FocusScope.of(dialogContext).unfocus();
                                                                              FocusManager.instance.primaryFocus?.unfocus();
                                                                            },
                                                                            child:
                                                                                PausealertWidget(
                                                                              name: containerUserRecord.displayName,
                                                                            ),
                                                                          ),
                                                                        );
                                                                      },
                                                                    );
                                                                  } else {
                                                                    logFirebaseEvent(
                                                                        'ImageViewRadius_navigate_to');

                                                                    context
                                                                        .pushNamed(
                                                                      PotentialMatchesProfileWidget
                                                                          .routeName,
                                                                      queryParameters:
                                                                          {
                                                                        'userRef':
                                                                            serializeParam(
                                                                          containerUserRecord
                                                                              .reference,
                                                                          ParamType
                                                                              .DocumentReference,
                                                                        ),
                                                                        'throughUserProfile':
                                                                            serializeParam(
                                                                          'yes',
                                                                          ParamType
                                                                              .String,
                                                                        ),
                                                                      }.withoutNulls,
                                                                    );
                                                                  }
                                                                },
                                                                child:
                                                                    Container(
                                                                  width: 70.0,
                                                                  height: 60.0,
                                                                  child: custom_widgets
                                                                      .ImageViewRadius(
                                                                    width: 70.0,
                                                                    height:
                                                                        60.0,
                                                                    imagePath:
                                                                        containerUserRecord
                                                                            .displayImage,
                                                                    topRight:
                                                                        999.0,
                                                                    bottomRight:
                                                                        999.0,
                                                                    bottomLeft:
                                                                        999.0,
                                                                    topLeft:
                                                                        999.0,
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          );
                                                        },
                                                      ),
                                                    );
                                                  }).divide(
                                                    SizedBox(width: 15.0),
                                                    filterFn: (rowIndex) {
                                                      final rowMembersRecord =
                                                          rowMembersRecordList[
                                                              rowIndex];
                                                      return communityDetailCopyCommunityRecord
                                                              .createdBy !=
                                                          rowMembersRecord
                                                              .userRef;
                                                    },
                                                  ),
                                                );
                                              },
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Divider(
                                      height: 12.0,
                                      thickness: 1.0,
                                      color: FlutterFlowTheme.of(context)
                                          .alternate,
                                    ),
                                    if (_model.about)
                                      Column(
                                        mainAxisSize: MainAxisSize.max,
                                        crossAxisAlignment:
                                            (FFCrossAxisAlignment.start)
                                                .flutterValue,
                                        textBaseline: TextBaseline.alphabetic,
                                        children: [
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    16.0, 12.0, 0.0, 0.0),
                                            child: Text(
                                              'about',
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .headlineSmall
                                                      .override(
                                                        fontFamily:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .headlineSmallFamily,
                                                        fontSize: 20.0,
                                                        letterSpacing: 0.0,
                                                        useGoogleFonts:
                                                            !FlutterFlowTheme
                                                                    .of(context)
                                                                .headlineSmallIsCustom,
                                                      ),
                                            ),
                                          ),
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    16.0, 8.0, 0.0, 12.0),
                                            child: Text(
                                              communityDetailCopyCommunityRecord
                                                  .description,
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .override(
                                                        fontFamily:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMediumFamily,
                                                        letterSpacing: 0.0,
                                                        useGoogleFonts:
                                                            !FlutterFlowTheme
                                                                    .of(context)
                                                                .labelMediumIsCustom,
                                                      ),
                                            ),
                                          ),
                                          Divider(
                                            height: 12.0,
                                            thickness: 1.0,
                                            color: FlutterFlowTheme.of(context)
                                                .alternate,
                                          ),
                                        ],
                                      ),
                                  ],
                                ).animateOnPageLoad(animationsMap[
                                    'columnOnPageLoadAnimation3']!),
                                Container(
                                  decoration: BoxDecoration(),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      if (parentColumnMembersRecord != null)
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  16.0, 12.0, 16.0, 12.0),
                                          child: Container(
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryBackground,
                                              borderRadius:
                                                  BorderRadius.circular(40.0),
                                              border: Border.all(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .alternate,
                                                width: 2.0,
                                              ),
                                            ),
                                            child: Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(8.0, 3.0, 4.0, 3.0),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.max,
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Expanded(
                                                    child: TextFormField(
                                                      controller: _model
                                                          .leaveComponentTextController,
                                                      focusNode: _model
                                                          .leaveComponentFocusNode,
                                                      onChanged: (_) =>
                                                          EasyDebounce.debounce(
                                                        '_model.leaveComponentTextController',
                                                        Duration(
                                                            milliseconds: 0),
                                                        () =>
                                                            safeSetState(() {}),
                                                      ),
                                                      autofocus: false,
                                                      obscureText: false,
                                                      decoration:
                                                          InputDecoration(
                                                        isDense: true,
                                                        labelStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .override(
                                                                  fontFamily: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMediumFamily,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  useGoogleFonts:
                                                                      !FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMediumIsCustom,
                                                                ),
                                                        hintText:
                                                            'leave a comment',
                                                        hintStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .override(
                                                                  fontFamily: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMediumFamily,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  useGoogleFonts:
                                                                      !FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMediumIsCustom,
                                                                ),
                                                        enabledBorder:
                                                            OutlineInputBorder(
                                                          borderSide:
                                                              BorderSide(
                                                            color: Color(
                                                                0x00000000),
                                                            width: 1.0,
                                                          ),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                        ),
                                                        focusedBorder:
                                                            OutlineInputBorder(
                                                          borderSide:
                                                              BorderSide(
                                                            color: Color(
                                                                0x00000000),
                                                            width: 1.0,
                                                          ),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                        ),
                                                        errorBorder:
                                                            OutlineInputBorder(
                                                          borderSide:
                                                              BorderSide(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .error,
                                                            width: 1.0,
                                                          ),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                        ),
                                                        focusedErrorBorder:
                                                            OutlineInputBorder(
                                                          borderSide:
                                                              BorderSide(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .error,
                                                            width: 1.0,
                                                          ),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                        ),
                                                        filled: true,
                                                        fillColor: FlutterFlowTheme
                                                                .of(context)
                                                            .secondaryBackground,
                                                      ),
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .override(
                                                                fontFamily: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMediumFamily,
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryText,
                                                                letterSpacing:
                                                                    0.0,
                                                                useGoogleFonts:
                                                                    !FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMediumIsCustom,
                                                              ),
                                                      cursorColor:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primaryText,
                                                      validator: _model
                                                          .leaveComponentTextControllerValidator
                                                          .asValidator(context),
                                                    ),
                                                  ),
                                                  Builder(
                                                    builder: (context) {
                                                      if (!(parentColumnMembersRecord !=
                                                          null)) {
                                                        return FlutterFlowIconButton(
                                                          borderRadius: 30.0,
                                                          buttonSize: 40.0,
                                                          fillColor:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .warning,
                                                          icon: Icon(
                                                            Icons.send,
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .primaryText,
                                                            size: 20.0,
                                                          ),
                                                          onPressed: () async {
                                                            logFirebaseEvent(
                                                                'COMMUNITY_DETAIL_COPY_send_ICN_ON_TAP');
                                                            logFirebaseEvent(
                                                                'IconButton_show_snack_bar');
                                                            ScaffoldMessenger
                                                                    .of(context)
                                                                .clearSnackBars();
                                                            ScaffoldMessenger
                                                                    .of(context)
                                                                .showSnackBar(
                                                              SnackBar(
                                                                content: Text(
                                                                  'Please join the community to send messages.',
                                                                  style:
                                                                      TextStyle(
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .primaryText,
                                                                  ),
                                                                ),
                                                                duration: Duration(
                                                                    milliseconds:
                                                                        4000),
                                                                backgroundColor:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .primary,
                                                              ),
                                                            );
                                                          },
                                                        );
                                                      } else {
                                                        return FlutterFlowIconButton(
                                                          borderRadius: 30.0,
                                                          buttonSize: 40.0,
                                                          fillColor:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .primary,
                                                          disabledColor:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .warning,
                                                          icon: Icon(
                                                            Icons.send,
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .primaryText,
                                                            size: 20.0,
                                                          ),
                                                          showLoadingIndicator:
                                                              true,
                                                          onPressed: (_model
                                                                          .leaveComponentTextController
                                                                          .text ==
                                                                      null ||
                                                                  _model.leaveComponentTextController
                                                                          .text ==
                                                                      '')
                                                              ? null
                                                              : () async {
                                                                  logFirebaseEvent(
                                                                      'COMMUNITY_DETAIL_COPY_send_ICN_ON_TAP');
                                                                  if (_model.leaveComponentTextController
                                                                              .text !=
                                                                          null &&
                                                                      _model.leaveComponentTextController
                                                                              .text !=
                                                                          '') {
                                                                    if (_model
                                                                        .comment) {
                                                                      return;
                                                                    }

                                                                    logFirebaseEvent(
                                                                        'IconButton_update_page_state');
                                                                    _model.comment =
                                                                        true;
                                                                    safeSetState(
                                                                        () {});
                                                                    logFirebaseEvent(
                                                                        'IconButton_backend_call');

                                                                    await MessagesRecord.createDoc(
                                                                            widget!.communityRef!)
                                                                        .set({
                                                                      ...createMessagesRecordData(
                                                                        text: _model
                                                                            .leaveComponentTextController
                                                                            .text,
                                                                        createdAt:
                                                                            getCurrentTimestamp,
                                                                        userRef:
                                                                            currentUserReference,
                                                                        isReply:
                                                                            false,
                                                                        communityRef:
                                                                            widget!.communityRef,
                                                                      ),
                                                                      ...mapToFirestore(
                                                                        {
                                                                          'message_seen_by':
                                                                              [
                                                                            currentUserReference
                                                                          ],
                                                                        },
                                                                      ),
                                                                    });
                                                                    logFirebaseEvent(
                                                                        'IconButton_clear_text_fields_pin_codes');
                                                                    safeSetState(
                                                                        () {
                                                                      _model
                                                                          .leaveComponentTextController
                                                                          ?.clear();
                                                                    });
                                                                    logFirebaseEvent(
                                                                        'IconButton_update_page_state');
                                                                    _model.comment =
                                                                        false;
                                                                    safeSetState(
                                                                        () {});
                                                                  } else {
                                                                    logFirebaseEvent(
                                                                        'IconButton_show_snack_bar');
                                                                    ScaffoldMessenger.of(
                                                                            context)
                                                                        .clearSnackBars();
                                                                    ScaffoldMessenger.of(
                                                                            context)
                                                                        .showSnackBar(
                                                                      SnackBar(
                                                                        content:
                                                                            Text(
                                                                          'please write a message first',
                                                                          style:
                                                                              TextStyle(
                                                                            color:
                                                                                FlutterFlowTheme.of(context).primaryText,
                                                                          ),
                                                                        ),
                                                                        duration:
                                                                            Duration(milliseconds: 4000),
                                                                        backgroundColor:
                                                                            FlutterFlowTheme.of(context).secondary,
                                                                      ),
                                                                    );
                                                                  }
                                                                },
                                                        );
                                                      }
                                                    },
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      Divider(
                                        height: 12.0,
                                        thickness: 1.0,
                                        color: FlutterFlowTheme.of(context)
                                            .alternate,
                                      ),
                                      custom_widgets.CommunityMessages(
                                        width: double.infinity,
                                        height: 500.0,
                                        community:
                                            communityDetailCopyCommunityRecord,
                                        isMember:
                                            parentColumnMembersRecord != null,
                                        member: parentColumnMembersRecord,
                                      ),
                                    ],
                                  ),
                                ).animateOnPageLoad(animationsMap[
                                    'containerOnPageLoadAnimation5']!),
                                if (!(parentColumnMembersRecord != null))
                                  Divider(
                                    height: 20.0,
                                    thickness: 1.0,
                                    color:
                                        FlutterFlowTheme.of(context).alternate,
                                  ),
                                if (!(parentColumnMembersRecord != null))
                                  Align(
                                    alignment: AlignmentDirectional(0.0, 0.0),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          16.0, 0.0, 16.0, 0.0),
                                      child: Text(
                                        'you\'re seeing a preview: join to chat and go to meet ups',
                                        style: FlutterFlowTheme.of(context)
                                            .headlineSmall
                                            .override(
                                              fontFamily:
                                                  FlutterFlowTheme.of(context)
                                                      .headlineSmallFamily,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              fontSize: 16.0,
                                              letterSpacing: 0.0,
                                              useGoogleFonts:
                                                  !FlutterFlowTheme.of(context)
                                                      .headlineSmallIsCustom,
                                            ),
                                      ),
                                    ),
                                  ),
                              ],
                              controller:
                                  _model.scrollingColumnScrollController,
                            ),
                          ),
                        ),
                      ),
                      if ((_model.leaveComponentFocusNode?.hasFocus ?? false) ==
                          false)
                        FutureBuilder<List<JoinRequestsRecord>>(
                          future: (_model.firestoreRequestCompleter ??=
                                  Completer<List<JoinRequestsRecord>>()
                                    ..complete(queryJoinRequestsRecordOnce(
                                      parent: widget!.communityRef,
                                      queryBuilder: (joinRequestsRecord) =>
                                          joinRequestsRecord
                                              .where(
                                                'status',
                                                isEqualTo: InvitationStatus
                                                    .pending
                                                    .serialize(),
                                              )
                                              .where(
                                                'user_ref',
                                                isEqualTo: currentUserReference,
                                              ),
                                      singleRecord: true,
                                    )))
                              .future,
                          builder: (context, snapshot) {
                            // Customize what your widget looks like when it's loading.
                            if (!snapshot.hasData) {
                              return EmptyWidget();
                            }
                            List<JoinRequestsRecord>
                                columnJoinRequestsRecordList = snapshot.data!;
                            final columnJoinRequestsRecord =
                                columnJoinRequestsRecordList.isNotEmpty
                                    ? columnJoinRequestsRecordList.first
                                    : null;

                            return Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                if (!(parentColumnMembersRecord != null) &&
                                    (communityDetailCopyCommunityRecord
                                            .createdBy !=
                                        parentColumnMembersRecord?.userRef) &&
                                    (communityDetailCopyCommunityRecord
                                                .communityType ==
                                            CommunityType.invite
                                        ? communityDetailCopyCommunityRecord
                                            .invitedUsers
                                            .contains(currentUserReference)
                                        : true))
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        16.0, 8.0, 16.0, 12.0),
                                    child: FFButtonWidget(
                                      onPressed:
                                          (communityDetailCopyCommunityRecord
                                                          .communityType ==
                                                      CommunityType.closed
                                                  ? (columnJoinRequestsRecord !=
                                                      null)
                                                  : false)
                                              ? null
                                              : () async {
                                                  logFirebaseEvent(
                                                      'COMMUNITY_DETAIL_COPY_JOIN_BTN_ON_TAP');
                                                  logFirebaseEvent(
                                                      'Button_backend_call');
                                                  _model.host = await UserRecord
                                                      .getDocumentOnce(
                                                          communityDetailCopyCommunityRecord
                                                              .createdBy!);
                                                  if (communityDetailCopyCommunityRecord
                                                          .communityType ==
                                                      CommunityType.open) {
                                                    logFirebaseEvent(
                                                        'Button_backend_call');

                                                    await MembersRecord
                                                            .createDoc(widget!
                                                                .communityRef!)
                                                        .set(
                                                            createMembersRecordData(
                                                      userRef:
                                                          currentUserReference,
                                                      joinedAt:
                                                          getCurrentTimestamp,
                                                      role: 'member',
                                                      notificationsEnabled:
                                                          true,
                                                    ));
                                                    logFirebaseEvent(
                                                        'Button_backend_call');

                                                    await widget!.communityRef!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'members': FieldValue
                                                              .increment(1),
                                                        },
                                                      ),
                                                    });
                                                    if (_model.host!
                                                        .isNotificationEnabled) {
                                                      logFirebaseEvent(
                                                          'Button_trigger_push_notification');
                                                      triggerPushNotification(
                                                        notificationTitle:
                                                            'Congratulations!',
                                                        notificationText:
                                                            '${currentUserDisplayName} has joined ${communityDetailCopyCommunityRecord.name}',
                                                        notificationSound:
                                                            'default',
                                                        userRefs: [
                                                          communityDetailCopyCommunityRecord
                                                              .createdBy!
                                                        ],
                                                        initialPageName:
                                                            'communityDetailCopy',
                                                        parameterData: {
                                                          'communityRef':
                                                              widget!
                                                                  .communityRef,
                                                        },
                                                      );
                                                    }
                                                    logFirebaseEvent(
                                                        'Button_backend_call');

                                                    await NotificationRecord
                                                        .collection
                                                        .doc()
                                                        .set({
                                                      ...createNotificationRecordData(
                                                        title:
                                                            '${currentUserDisplayName} has joined ${communityDetailCopyCommunityRecord.name}',
                                                        sentBy:
                                                            currentUserReference,
                                                        user:
                                                            communityDetailCopyCommunityRecord
                                                                .createdBy,
                                                        notificationType:
                                                            'join Community',
                                                        seen: false,
                                                        community: widget!
                                                            .communityRef,
                                                      ),
                                                      ...mapToFirestore(
                                                        {
                                                          'sent_at': FieldValue
                                                              .serverTimestamp(),
                                                        },
                                                      ),
                                                    });
                                                    logFirebaseEvent(
                                                        'Button_show_snack_bar');
                                                    ScaffoldMessenger.of(
                                                            context)
                                                        .showSnackBar(
                                                      SnackBar(
                                                        content: Text(
                                                          'You’ve joined ${communityDetailCopyCommunityRecord.name} successfully!',
                                                          style: TextStyle(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .primaryText,
                                                          ),
                                                        ),
                                                        duration: Duration(
                                                            milliseconds: 4000),
                                                        backgroundColor:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .secondary,
                                                      ),
                                                    );
                                                  } else if (communityDetailCopyCommunityRecord
                                                          .communityType ==
                                                      CommunityType.closed) {
                                                    logFirebaseEvent(
                                                        'Button_backend_call');

                                                    await JoinRequestsRecord
                                                            .createDoc(widget!
                                                                .communityRef!)
                                                        .set(
                                                            createJoinRequestsRecordData(
                                                      userRef:
                                                          currentUserReference,
                                                      hostRef:
                                                          communityDetailCopyCommunityRecord
                                                              .createdBy,
                                                      createdAt:
                                                          getCurrentTimestamp,
                                                      status: InvitationStatus
                                                          .pending,
                                                    ));
                                                    if (_model.host!
                                                        .isNotificationEnabled) {
                                                      logFirebaseEvent(
                                                          'Button_trigger_push_notification');
                                                      triggerPushNotification(
                                                        notificationTitle:
                                                            'Join request',
                                                        notificationText:
                                                            '${currentUserDisplayName} sent request to join ${communityDetailCopyCommunityRecord.name}',
                                                        notificationSound:
                                                            'default',
                                                        userRefs: [
                                                          communityDetailCopyCommunityRecord
                                                              .createdBy!
                                                        ],
                                                        initialPageName:
                                                            'communityDetailCopy',
                                                        parameterData: {
                                                          'communityRef':
                                                              widget!
                                                                  .communityRef,
                                                        },
                                                      );
                                                    }
                                                    logFirebaseEvent(
                                                        'Button_backend_call');

                                                    await NotificationRecord
                                                        .collection
                                                        .doc()
                                                        .set({
                                                      ...createNotificationRecordData(
                                                        title:
                                                            '${currentUserDisplayName} sent request to join ${communityDetailCopyCommunityRecord.name}',
                                                        sentBy:
                                                            currentUserReference,
                                                        user:
                                                            communityDetailCopyCommunityRecord
                                                                .createdBy,
                                                        notificationType:
                                                            'join request Community',
                                                        seen: false,
                                                        community: widget!
                                                            .communityRef,
                                                      ),
                                                      ...mapToFirestore(
                                                        {
                                                          'sent_at': FieldValue
                                                              .serverTimestamp(),
                                                        },
                                                      ),
                                                    });
                                                    logFirebaseEvent(
                                                        'Button_show_snack_bar');
                                                    ScaffoldMessenger.of(
                                                            context)
                                                        .showSnackBar(
                                                      SnackBar(
                                                        content: Text(
                                                          'Request sent to ${communityDetailCopyCommunityRecord.name} host',
                                                          style: TextStyle(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .primaryText,
                                                          ),
                                                        ),
                                                        duration: Duration(
                                                            milliseconds: 4000),
                                                        backgroundColor:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .secondary,
                                                      ),
                                                    );
                                                  } else if (communityDetailCopyCommunityRecord
                                                          .communityType ==
                                                      CommunityType.invite) {
                                                    logFirebaseEvent(
                                                        'Button_backend_call');

                                                    await MembersRecord
                                                            .createDoc(widget!
                                                                .communityRef!)
                                                        .set(
                                                            createMembersRecordData(
                                                      userRef:
                                                          currentUserReference,
                                                      joinedAt:
                                                          getCurrentTimestamp,
                                                      role: 'member',
                                                      notificationsEnabled:
                                                          true,
                                                    ));
                                                    logFirebaseEvent(
                                                        'Button_backend_call');

                                                    await widget!.communityRef!
                                                        .update({
                                                      ...mapToFirestore(
                                                        {
                                                          'members': FieldValue
                                                              .increment(1),
                                                          'invited_users':
                                                              FieldValue
                                                                  .arrayRemove([
                                                            currentUserReference
                                                          ]),
                                                        },
                                                      ),
                                                    });
                                                    if (_model.host!
                                                        .isNotificationEnabled) {
                                                      logFirebaseEvent(
                                                          'Button_trigger_push_notification');
                                                      triggerPushNotification(
                                                        notificationTitle:
                                                            'Congratulations!',
                                                        notificationText:
                                                            '${currentUserDisplayName} has joined ${communityDetailCopyCommunityRecord.name} from your invitation',
                                                        notificationSound:
                                                            'default',
                                                        userRefs: [
                                                          communityDetailCopyCommunityRecord
                                                              .createdBy!
                                                        ],
                                                        initialPageName:
                                                            'communityDetailCopy',
                                                        parameterData: {
                                                          'communityRef':
                                                              widget!
                                                                  .communityRef,
                                                        },
                                                      );
                                                    }
                                                    logFirebaseEvent(
                                                        'Button_backend_call');

                                                    await NotificationRecord
                                                        .collection
                                                        .doc()
                                                        .set({
                                                      ...createNotificationRecordData(
                                                        title:
                                                            '${currentUserDisplayName} has joined ${communityDetailCopyCommunityRecord.name} from your invitation',
                                                        sentBy:
                                                            currentUserReference,
                                                        user:
                                                            communityDetailCopyCommunityRecord
                                                                .createdBy,
                                                        notificationType:
                                                            'join Community',
                                                        seen: false,
                                                        community: widget!
                                                            .communityRef,
                                                      ),
                                                      ...mapToFirestore(
                                                        {
                                                          'sent_at': FieldValue
                                                              .serverTimestamp(),
                                                        },
                                                      ),
                                                    });
                                                    logFirebaseEvent(
                                                        'Button_show_snack_bar');
                                                    ScaffoldMessenger.of(
                                                            context)
                                                        .showSnackBar(
                                                      SnackBar(
                                                        content: Text(
                                                          'You’ve joined ${communityDetailCopyCommunityRecord.name} successfully!',
                                                          style: TextStyle(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .primaryText,
                                                          ),
                                                        ),
                                                        duration: Duration(
                                                            milliseconds: 4000),
                                                        backgroundColor:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .secondary,
                                                      ),
                                                    );
                                                    logFirebaseEvent(
                                                        'Button_refresh_database_request');
                                                    safeSetState(() => _model
                                                            .firestoreRequestCompleter =
                                                        null);
                                                    await _model
                                                        .waitForFirestoreRequestCompleted();
                                                  }

                                                  logFirebaseEvent(
                                                      'Button_clear_query_cache');
                                                  _model
                                                      .clearCommunityMembersCacheKey(
                                                          widget!.communityRef
                                                              ?.id);

                                                  safeSetState(() {});
                                                },
                                      text: 'join',
                                      options: FFButtonOptions(
                                        width: double.infinity,
                                        height: 45.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        textStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .override(
                                              fontFamily:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmallFamily,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              letterSpacing: 0.0,
                                              useGoogleFonts:
                                                  !FlutterFlowTheme.of(context)
                                                      .titleSmallIsCustom,
                                            ),
                                        elevation: 0.0,
                                        borderRadius:
                                            BorderRadius.circular(40.0),
                                        disabledColor:
                                            FlutterFlowTheme.of(context)
                                                .warning,
                                      ),
                                    ).animateOnPageLoad(animationsMap[
                                        'buttonOnPageLoadAnimation']!),
                                  ),
                              ],
                            );
                          },
                        ),
                    ],
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
}
