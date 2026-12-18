import '/auth/base_auth_user_provider.dart';
import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/push_notifications/push_notifications_util.dart';
import '/backend/schema/enums/enums.dart';
import '/communities/community_option/community_option_widget.dart';
import '/communities/delete_community/delete_community_widget.dart';
import '/components/empty_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_styled_border.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:async';
import 'dart:math';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/index.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'community_detail_model.dart';
export 'community_detail_model.dart';

class CommunityDetailWidget extends StatefulWidget {
  const CommunityDetailWidget({
    super.key,
    required this.communityRef,
  });

  final DocumentReference? communityRef;

  static String routeName = 'communityDetail';
  static String routePath = '/communityDetail';

  @override
  State<CommunityDetailWidget> createState() => _CommunityDetailWidgetState();
}

class _CommunityDetailWidgetState extends State<CommunityDetailWidget>
    with TickerProviderStateMixin {
  late CommunityDetailModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CommunityDetailModel());

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'communityDetail'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('COMMUNITY_DETAIL_communityDetail_ON_INIT');
      logFirebaseEvent('communityDetail_custom_action');
      unawaited(
        () async {
          await actions.logScreenView(
            getCurrentRoute(context) == '/'
                ? (loggedIn == true ? '/splashScreen' : '/login')
                : getCurrentRoute(context),
          );
        }(),
      );
      logFirebaseEvent('communityDetail_custom_action');
      unawaited(
        () async {
          await actions.getCommunityMessage(
            widget!.communityRef!,
            currentUserReference,
          );
        }(),
      );
    });

    _model.tabBarController = TabController(
      vsync: this,
      length: 2,
      initialIndex: 0,
    )..addListener(() => safeSetState(() {}));

    _model.leaveComponentTextController ??= TextEditingController();
    _model.leaveComponentFocusNode ??= FocusNode();

    animationsMap.addAll({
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

        final communityDetailCommunityRecord = snapshot.data!;

        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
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
                  logFirebaseEvent('COMMUNITY_DETAIL_arrow_back_ios_rounded_');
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
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            16.0, 8.0, 16.0, 12.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment:
                              (FFMainAxisAlignment.start).flutterValue,
                          crossAxisAlignment:
                              (FFCrossAxisAlignment.start).flutterValue,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(16.0),
                              child: Container(
                                width: 104.0,
                                height: 104.0,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16.0),
                                ),
                                child: Container(
                                  width: 104.0,
                                  height: 104.0,
                                  child: custom_widgets.ImageViewRadius(
                                    width: 104.0,
                                    height: 104.0,
                                    imagePath: communityDetailCommunityRecord
                                        .communityImage,
                                    topRight: 16.0,
                                    bottomRight: 16.0,
                                    bottomLeft: 16.0,
                                    topLeft: 16.0,
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    12.0, 0.0, 0.0, 0.0),
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      (FFMainAxisAlignment.start).flutterValue,
                                  crossAxisAlignment:
                                      (FFCrossAxisAlignment.start).flutterValue,
                                  textBaseline: TextBaseline.alphabetic,
                                  children: [
                                    Text(
                                      communityDetailCommunityRecord.name,
                                      maxLines: 2,
                                      style: FlutterFlowTheme.of(context)
                                          .headlineSmall
                                          .override(
                                            fontFamily:
                                                FlutterFlowTheme.of(context)
                                                    .headlineSmallFamily,
                                            letterSpacing: 0.0,
                                            useGoogleFonts:
                                                !FlutterFlowTheme.of(context)
                                                    .headlineSmallIsCustom,
                                          ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          (FFMainAxisAlignment.start)
                                              .flutterValue,
                                      crossAxisAlignment:
                                          (FFCrossAxisAlignment.center)
                                              .flutterValue,
                                      textBaseline: TextBaseline.alphabetic,
                                      children: [
                                        if (communityDetailCommunityRecord
                                                .createdBy ==
                                            currentUserReference)
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Icon(
                                                Icons.star_sharp,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                size: 20.0,
                                              ),
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        10.0, 0.0, 10.0, 0.0),
                                                child: Text(
                                                  'host',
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
                                        if ((communityDetailCommunityRecord
                                                    .createdBy !=
                                                currentUserReference) &&
                                            (parentColumnMembersRecord != null))
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Icon(
                                                Icons.verified_rounded,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                size: 20.0,
                                              ),
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        10.0, 0.0, 10.0, 0.0),
                                                child: Text(
                                                  'member',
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
                                      ].divide(SizedBox(width: 6.0)),
                                    ),
                                    Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          (FFMainAxisAlignment.start)
                                              .flutterValue,
                                      crossAxisAlignment:
                                          (FFCrossAxisAlignment.center)
                                              .flutterValue,
                                      textBaseline: TextBaseline.alphabetic,
                                      children: [
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 10.0),
                                          child: SingleChildScrollView(
                                            scrollDirection: Axis.horizontal,
                                            child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                if (communityDetailCommunityRecord
                                                        .communityType ==
                                                    CommunityType.open)
                                                  Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Icon(
                                                        Icons.public_sharp,
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primary,
                                                        size: 20.0,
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
                                                          style: FlutterFlowTheme
                                                                  .of(context)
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
                                                if (communityDetailCommunityRecord
                                                        .communityType ==
                                                    CommunityType.closed)
                                                  Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Icon(
                                                        Icons.lock,
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primary,
                                                        size: 20.0,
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
                                                          style: FlutterFlowTheme
                                                                  .of(context)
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
                                                if (communityDetailCommunityRecord
                                                        .communityType ==
                                                    CommunityType.invite)
                                                  Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Icon(
                                                        Icons.link,
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primary,
                                                        size: 20.0,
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
                                                          style: FlutterFlowTheme
                                                                  .of(context)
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
                                              ],
                                            ),
                                          ),
                                        ),
                                      ].divide(SizedBox(width: 6.0)),
                                    ),
                                    Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          (FFMainAxisAlignment.start)
                                              .flutterValue,
                                      crossAxisAlignment:
                                          (FFCrossAxisAlignment.center)
                                              .flutterValue,
                                      textBaseline: TextBaseline.alphabetic,
                                      children: [
                                        Icon(
                                          Icons.groups_outlined,
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryText,
                                          size: 15.0,
                                        ),
                                        Text(
                                          '${communityDetailCommunityRecord.members.toString()} members',
                                          style: FlutterFlowTheme.of(context)
                                              .bodySmall
                                              .override(
                                                fontFamily:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmallFamily,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                letterSpacing: 0.0,
                                                useGoogleFonts:
                                                    !FlutterFlowTheme.of(
                                                            context)
                                                        .bodySmallIsCustom,
                                              ),
                                        ),
                                        Builder(
                                          builder: (context) =>
                                              FlutterFlowIconButton(
                                            buttonSize: 40.0,
                                            icon: Icon(
                                              Icons.more_horiz,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              size: 18.0,
                                            ),
                                            onPressed: () async {
                                              logFirebaseEvent(
                                                  'COMMUNITY_DETAIL_PAGE_IconButton_ON_TAP');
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
                                                        FocusManager.instance
                                                            .primaryFocus
                                                            ?.unfocus();
                                                      },
                                                      child:
                                                          CommunityOptionWidget(
                                                        member:
                                                            parentColumnMembersRecord !=
                                                                null,
                                                        memberDoc:
                                                            parentColumnMembersRecord,
                                                      ),
                                                    ),
                                                  );
                                                },
                                              );
                                            },
                                          ),
                                        ),
                                      ].divide(SizedBox(width: 6.0)),
                                    ),
                                  ].divide(SizedBox(height: 5.0)),
                                ),
                              ),
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.end).flutterValue,
                              children: [
                                if (parentColumnMembersRecord != null)
                                  FlutterFlowIconButton(
                                    buttonSize: 40.0,
                                    icon: Icon(
                                      Icons.ios_share,
                                      color: FlutterFlowTheme.of(context)
                                          .primaryText,
                                      size: 20.0,
                                    ),
                                    onPressed: () async {
                                      logFirebaseEvent(
                                          'COMMUNITY_DETAIL_PAGE_IconButton_ON_TAP');
                                      logFirebaseEvent(
                                          'IconButton_navigate_to');

                                      context.pushNamed(
                                        ShareCommunityWidget.routeName,
                                        queryParameters: {
                                          'community': serializeParam(
                                            widget!.communityRef,
                                            ParamType.DocumentReference,
                                          ),
                                        }.withoutNulls,
                                      );
                                    },
                                  ),
                                if (communityDetailCommunityRecord.createdBy ==
                                    currentUserReference)
                                  InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'COMMUNITY_DETAIL_PAGE_Icon_ON_TAP');
                                      logFirebaseEvent('Icon_navigate_to');

                                      context.pushNamed(
                                        CommunitiesEditWidget.routeName,
                                        queryParameters: {
                                          'community': serializeParam(
                                            communityDetailCommunityRecord,
                                            ParamType.Document,
                                          ),
                                        }.withoutNulls,
                                        extra: <String, dynamic>{
                                          'community':
                                              communityDetailCommunityRecord,
                                        },
                                      );
                                    },
                                    child: Icon(
                                      Icons.edit_outlined,
                                      color: FlutterFlowTheme.of(context)
                                          .primaryText,
                                      size: 24.0,
                                    ),
                                  ),
                                if (communityDetailCommunityRecord.createdBy ==
                                    currentUserReference)
                                  InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'COMMUNITY_DETAIL_PAGE_Icon_ON_TAP');
                                      logFirebaseEvent('Icon_bottom_sheet');
                                      await showModalBottomSheet(
                                        isScrollControlled: true,
                                        useSafeArea: true,
                                        context: context,
                                        builder: (context) {
                                          return GestureDetector(
                                            onTap: () {
                                              FocusScope.of(context).unfocus();
                                              FocusManager.instance.primaryFocus
                                                  ?.unfocus();
                                            },
                                            child: Padding(
                                              padding: MediaQuery.viewInsetsOf(
                                                  context),
                                              child: DeleteCommunityWidget(
                                                community: widget!.communityRef,
                                              ),
                                            ),
                                          );
                                        },
                                      ).then((value) => safeSetState(() {}));
                                    },
                                    child: Icon(
                                      Icons.delete_outline,
                                      color: FlutterFlowTheme.of(context)
                                          .primaryText,
                                      size: 24.0,
                                    ),
                                  ),
                              ].divide(SizedBox(height: 8.0)),
                            ),
                          ].divide(SizedBox(width: 12.0)),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          height: 620.0,
                          decoration: BoxDecoration(),
                          child: StreamBuilder<List<EventsRecord>>(
                            stream: queryEventsRecord(
                              queryBuilder: (eventsRecord) =>
                                  eventsRecord.where(
                                'start_time',
                                isGreaterThanOrEqualTo: getCurrentTimestamp,
                              ),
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
                              List<EventsRecord> tabBarEventsRecordList =
                                  snapshot.data!;

                              return Column(
                                children: [
                                  Align(
                                    alignment: Alignment(0.0, 0),
                                    child: TabBar(
                                      labelColor: FlutterFlowTheme.of(context)
                                          .primaryText,
                                      unselectedLabelColor:
                                          FlutterFlowTheme.of(context)
                                              .secondaryText,
                                      labelStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMediumFamily,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                            useGoogleFonts:
                                                !FlutterFlowTheme.of(context)
                                                    .bodyMediumIsCustom,
                                          ),
                                      unselectedLabelStyle: TextStyle(),
                                      indicatorColor:
                                          FlutterFlowTheme.of(context).primary,
                                      indicatorWeight: 2.0,
                                      tabs: [
                                        Tab(
                                          text: 'discussions',
                                        ),
                                        Tab(
                                          text:
                                              'meet ups · ${tabBarEventsRecordList.length.toString()}',
                                        ),
                                      ],
                                      controller: _model.tabBarController,
                                      onTap: (i) async {
                                        [() async {}, () async {}][i]();
                                      },
                                    ),
                                  ),
                                  Expanded(
                                    child: TabBarView(
                                      controller: _model.tabBarController,
                                      children: [
                                        Container(
                                          child: Padding(
                                            padding: EdgeInsets.all(16.0),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  (FFMainAxisAlignment.start)
                                                      .flutterValue,
                                              crossAxisAlignment:
                                                  (FFCrossAxisAlignment.start)
                                                      .flutterValue,
                                              textBaseline:
                                                  TextBaseline.alphabetic,
                                              children: [
                                                if (parentColumnMembersRecord !=
                                                    null)
                                                  Container(
                                                    decoration: BoxDecoration(
                                                      color: FlutterFlowTheme
                                                              .of(context)
                                                          .secondaryBackground,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              40.0),
                                                      border: Border.all(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .alternate,
                                                        width: 2.0,
                                                      ),
                                                    ),
                                                    child: Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  8.0,
                                                                  3.0,
                                                                  4.0,
                                                                  3.0),
                                                      child: Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          Expanded(
                                                            child:
                                                                TextFormField(
                                                              controller: _model
                                                                  .leaveComponentTextController,
                                                              focusNode: _model
                                                                  .leaveComponentFocusNode,
                                                              onChanged: (_) =>
                                                                  EasyDebounce
                                                                      .debounce(
                                                                '_model.leaveComponentTextController',
                                                                Duration(
                                                                    milliseconds:
                                                                        0),
                                                                () =>
                                                                    safeSetState(
                                                                        () {}),
                                                              ),
                                                              autofocus: false,
                                                              obscureText:
                                                                  false,
                                                              decoration:
                                                                  InputDecoration(
                                                                isDense: true,
                                                                hintText:
                                                                    'start a discussion...',
                                                                hintStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .override(
                                                                      fontFamily:
                                                                          FlutterFlowTheme.of(context)
                                                                              .labelMediumFamily,
                                                                      letterSpacing:
                                                                          0.0,
                                                                      useGoogleFonts:
                                                                          !FlutterFlowTheme.of(context)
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
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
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
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .error,
                                                                    width: 1.0,
                                                                  ),
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              8.0),
                                                                ),
                                                                filled: true,
                                                                fillColor: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryBackground,
                                                              ),
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMedium
                                                                  .override(
                                                                    fontFamily:
                                                                        FlutterFlowTheme.of(context)
                                                                            .bodyMediumFamily,
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .secondaryText,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    useGoogleFonts:
                                                                        !FlutterFlowTheme.of(context)
                                                                            .bodyMediumIsCustom,
                                                                  ),
                                                              cursorColor:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .primaryText,
                                                              validator: _model
                                                                  .leaveComponentTextControllerValidator
                                                                  .asValidator(
                                                                      context),
                                                            ),
                                                          ),
                                                          Builder(
                                                            builder: (context) {
                                                              if (!(parentColumnMembersRecord !=
                                                                  null)) {
                                                                return FlutterFlowIconButton(
                                                                  borderRadius:
                                                                      30.0,
                                                                  buttonSize:
                                                                      40.0,
                                                                  fillColor: FlutterFlowTheme.of(
                                                                          context)
                                                                      .warning,
                                                                  icon: Icon(
                                                                    Icons.send,
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .primaryText,
                                                                    size: 20.0,
                                                                  ),
                                                                  onPressed:
                                                                      () async {
                                                                    logFirebaseEvent(
                                                                        'COMMUNITY_DETAIL_PAGE_send_ICN_ON_TAP');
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
                                                                          'Please join the community to send messages.',
                                                                          style:
                                                                              TextStyle(
                                                                            color:
                                                                                FlutterFlowTheme.of(context).primaryText,
                                                                          ),
                                                                        ),
                                                                        duration:
                                                                            Duration(milliseconds: 4000),
                                                                        backgroundColor:
                                                                            FlutterFlowTheme.of(context).primary,
                                                                      ),
                                                                    );
                                                                  },
                                                                );
                                                              } else {
                                                                return FlutterFlowIconButton(
                                                                  borderRadius:
                                                                      30.0,
                                                                  buttonSize:
                                                                      40.0,
                                                                  fillColor: FlutterFlowTheme.of(
                                                                          context)
                                                                      .primary,
                                                                  disabledColor:
                                                                      FlutterFlowTheme.of(
                                                                              context)
                                                                          .warning,
                                                                  icon: Icon(
                                                                    Icons.send,
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .primaryText,
                                                                    size: 20.0,
                                                                  ),
                                                                  showLoadingIndicator:
                                                                      true,
                                                                  onPressed: (_model.leaveComponentTextController.text ==
                                                                              null ||
                                                                          _model.leaveComponentTextController.text ==
                                                                              '')
                                                                      ? null
                                                                      : () async {
                                                                          logFirebaseEvent(
                                                                              'COMMUNITY_DETAIL_PAGE_send_ICN_ON_TAP');
                                                                          if (_model.leaveComponentTextController.text != null &&
                                                                              _model.leaveComponentTextController.text != '') {
                                                                            if (_model.comment) {
                                                                              return;
                                                                            }

                                                                            logFirebaseEvent('IconButton_update_page_state');
                                                                            _model.comment =
                                                                                true;
                                                                            safeSetState(() {});
                                                                            logFirebaseEvent('IconButton_backend_call');

                                                                            await MessagesRecord.createDoc(widget!.communityRef!).set({
                                                                              ...createMessagesRecordData(
                                                                                text: _model.leaveComponentTextController.text,
                                                                                createdAt: getCurrentTimestamp,
                                                                                userRef: currentUserReference,
                                                                                isReply: false,
                                                                                communityRef: widget!.communityRef,
                                                                              ),
                                                                              ...mapToFirestore(
                                                                                {
                                                                                  'message_seen_by': [
                                                                                    currentUserReference
                                                                                  ],
                                                                                },
                                                                              ),
                                                                            });
                                                                            logFirebaseEvent('IconButton_clear_text_fields_pin_codes');
                                                                            safeSetState(() {
                                                                              _model.leaveComponentTextController?.clear();
                                                                            });
                                                                            logFirebaseEvent('IconButton_update_page_state');
                                                                            _model.comment =
                                                                                false;
                                                                            safeSetState(() {});
                                                                          } else {
                                                                            logFirebaseEvent('IconButton_show_snack_bar');
                                                                            ScaffoldMessenger.of(context).clearSnackBars();
                                                                            ScaffoldMessenger.of(context).showSnackBar(
                                                                              SnackBar(
                                                                                content: Text(
                                                                                  'please write a message first',
                                                                                  style: TextStyle(
                                                                                    color: FlutterFlowTheme.of(context).primaryText,
                                                                                  ),
                                                                                ),
                                                                                duration: Duration(milliseconds: 4000),
                                                                                backgroundColor: FlutterFlowTheme.of(context).secondary,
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
                                                Align(
                                                  alignment:
                                                      AlignmentDirectional(
                                                          -1.0, 0.0),
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 14.0,
                                                                0.0, 8.0),
                                                    child: Text(
                                                      'recent discussions',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .titleSmall
                                                              .override(
                                                                fontFamily: FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmallFamily,
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryText,
                                                                letterSpacing:
                                                                    0.0,
                                                                useGoogleFonts:
                                                                    !FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleSmallIsCustom,
                                                              ),
                                                    ),
                                                  ),
                                                ),
                                                if (!(parentColumnMembersRecord !=
                                                        null) &&
                                                    (communityDetailCommunityRecord
                                                            .communityType !=
                                                        CommunityType.open))
                                                  Expanded(
                                                    child: Container(
                                                      width: double.infinity,
                                                      height: 320.0,
                                                      child: custom_widgets
                                                          .CommunityLockedPreview(
                                                        width: double.infinity,
                                                        height: 320.0,
                                                        isInviteOnly:
                                                            communityDetailCommunityRecord
                                                                    .communityType ==
                                                                CommunityType
                                                                    .invite,
                                                        communityPath: widget!
                                                            .communityRef!.path,
                                                        hostPath:
                                                            communityDetailCommunityRecord
                                                                .createdBy!
                                                                .path,
                                                      ),
                                                    ),
                                                  ),
                                                if ((parentColumnMembersRecord !=
                                                        null) ||
                                                    (communityDetailCommunityRecord
                                                            .communityType ==
                                                        CommunityType.open))
                                                  Expanded(
                                                    child: custom_widgets
                                                        .CommunityMessages(
                                                      width: double.infinity,
                                                      height: 500.0,
                                                      community:
                                                          communityDetailCommunityRecord,
                                                      isMember:
                                                          parentColumnMembersRecord !=
                                                              null,
                                                      member:
                                                          parentColumnMembersRecord,
                                                    ),
                                                  ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  16.0, 12.0, 16.0, 0.0),
                                          child: SingleChildScrollView(
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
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
                                                        'COMMUNITY_DETAIL_Container_doexsl7i_ON_T');
                                                    logFirebaseEvent(
                                                        'Container_navigate_to');

                                                    context.pushNamed(
                                                        LinkUpCreateWidget
                                                            .routeName);
                                                  },
                                                  child: Container(
                                                    width: double.infinity,
                                                    height: 50.0,
                                                    decoration: BoxDecoration(
                                                      color: FlutterFlowTheme
                                                              .of(context)
                                                          .secondaryBackground,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              20.0),
                                                      border:
                                                          FlutterFlowStyledBorder(
                                                        side: BorderSide(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .primary,
                                                        ),
                                                        style:
                                                            FlutterFlowDashStyle
                                                                .dotted,
                                                        dashGap: 4.0,
                                                      ),
                                                    ),
                                                    child: Row(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      mainAxisAlignment:
                                                          (FFMainAxisAlignment
                                                                  .center)
                                                              .flutterValue,
                                                      children: [
                                                        Icon(
                                                          Icons.add,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .accent4,
                                                          size: 24.0,
                                                        ),
                                                        Text(
                                                          'plan meet up',
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                fontFamily: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMediumFamily,
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .accent4,
                                                                fontSize: 16.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                useGoogleFonts:
                                                                    !FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMediumIsCustom,
                                                              ),
                                                        ),
                                                      ].divide(
                                                          SizedBox(width: 4.0)),
                                                    ),
                                                  ),
                                                ),
                                                Builder(
                                                  builder: (context) {
                                                    final item =
                                                        tabBarEventsRecordList
                                                            .toList();

                                                    return ListView.builder(
                                                      padding: EdgeInsets.zero,
                                                      primary: false,
                                                      shrinkWrap: true,
                                                      scrollDirection:
                                                          Axis.vertical,
                                                      itemCount: item.length,
                                                      itemBuilder:
                                                          (context, itemIndex) {
                                                        final itemItem =
                                                            item[itemIndex];
                                                        return InkWell(
                                                          splashColor: Colors
                                                              .transparent,
                                                          focusColor: Colors
                                                              .transparent,
                                                          hoverColor: Colors
                                                              .transparent,
                                                          highlightColor: Colors
                                                              .transparent,
                                                          onTap: () async {
                                                            logFirebaseEvent(
                                                                'COMMUNITY_DETAIL_PAGE_Container_ON_TAP');
                                                            if (parentColumnMembersRecord !=
                                                                null) {
                                                              if (itemItem
                                                                      .role ==
                                                                  'admin') {
                                                                logFirebaseEvent(
                                                                    'Container_navigate_to');

                                                                context
                                                                    .pushNamed(
                                                                  AdminLinkUpDetailsWidget
                                                                      .routeName,
                                                                  queryParameters:
                                                                      {
                                                                    'eventDoc':
                                                                        serializeParam(
                                                                      itemItem,
                                                                      ParamType
                                                                          .Document,
                                                                    ),
                                                                  }.withoutNulls,
                                                                  extra: <String,
                                                                      dynamic>{
                                                                    'eventDoc':
                                                                        itemItem,
                                                                  },
                                                                );
                                                              } else {
                                                                logFirebaseEvent(
                                                                    'Container_navigate_to');

                                                                context
                                                                    .pushNamed(
                                                                  LinkUpDetailsWidget
                                                                      .routeName,
                                                                  queryParameters:
                                                                      {
                                                                    'eventRef':
                                                                        serializeParam(
                                                                      itemItem,
                                                                      ParamType
                                                                          .Document,
                                                                    ),
                                                                  }.withoutNulls,
                                                                  extra: <String,
                                                                      dynamic>{
                                                                    'eventRef':
                                                                        itemItem,
                                                                  },
                                                                );
                                                              }
                                                            }
                                                          },
                                                          child: ClipRRect(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        16.0),
                                                            child: Container(
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryBackground,
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            16.0),
                                                                border:
                                                                    Border.all(
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondary,
                                                                  width: 1.0,
                                                                ),
                                                              ),
                                                              child: Column(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                mainAxisAlignment:
                                                                    (FFMainAxisAlignment
                                                                            .start)
                                                                        .flutterValue,
                                                                crossAxisAlignment:
                                                                    (FFCrossAxisAlignment
                                                                            .start)
                                                                        .flutterValue,
                                                                textBaseline:
                                                                    TextBaseline
                                                                        .alphabetic,
                                                                children: [
                                                                  ClipRRect(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            16.0),
                                                                    child:
                                                                        CachedNetworkImage(
                                                                      fadeInDuration:
                                                                          Duration(
                                                                              milliseconds: 500),
                                                                      fadeOutDuration:
                                                                          Duration(
                                                                              milliseconds: 500),
                                                                      imageUrl:
                                                                          itemItem
                                                                              .coverImage,
                                                                      width: double
                                                                          .infinity,
                                                                      height:
                                                                          110.0,
                                                                      fit: BoxFit
                                                                          .cover,
                                                                    ),
                                                                  ),
                                                                  Padding(
                                                                    padding:
                                                                        EdgeInsets.all(
                                                                            12.0),
                                                                    child:
                                                                        Column(
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .max,
                                                                      mainAxisAlignment:
                                                                          (FFMainAxisAlignment.start)
                                                                              .flutterValue,
                                                                      crossAxisAlignment:
                                                                          (FFCrossAxisAlignment.start)
                                                                              .flutterValue,
                                                                      textBaseline:
                                                                          TextBaseline
                                                                              .alphabetic,
                                                                      children:
                                                                          [
                                                                        Text(
                                                                          itemItem
                                                                              .name,
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .titleMedium
                                                                              .override(
                                                                                fontFamily: FlutterFlowTheme.of(context).titleMediumFamily,
                                                                                color: FlutterFlowTheme.of(context).primaryText,
                                                                                letterSpacing: 0.0,
                                                                                useGoogleFonts: !FlutterFlowTheme.of(context).titleMediumIsCustom,
                                                                              ),
                                                                        ),
                                                                        Text(
                                                                          '${dateTimeFormat("MMMEd", itemItem.startTime)} · ${dateTimeFormat("jm", itemItem.startTime)}',
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .bodySmall
                                                                              .override(
                                                                                fontFamily: FlutterFlowTheme.of(context).bodySmallFamily,
                                                                                color: FlutterFlowTheme.of(context).secondaryText,
                                                                                letterSpacing: 0.0,
                                                                                useGoogleFonts: !FlutterFlowTheme.of(context).bodySmallIsCustom,
                                                                              ),
                                                                        ),
                                                                        Row(
                                                                          mainAxisSize:
                                                                              MainAxisSize.max,
                                                                          mainAxisAlignment:
                                                                              (FFMainAxisAlignment.spaceBetween).flutterValue,
                                                                          crossAxisAlignment:
                                                                              (FFCrossAxisAlignment.center).flutterValue,
                                                                          textBaseline:
                                                                              TextBaseline.alphabetic,
                                                                          children: [
                                                                            Text(
                                                                              '${itemItem.attending.length.toString()} going',
                                                                              style: FlutterFlowTheme.of(context).bodySmall.override(
                                                                                    fontFamily: FlutterFlowTheme.of(context).bodySmallFamily,
                                                                                    letterSpacing: 0.0,
                                                                                    useGoogleFonts: !FlutterFlowTheme.of(context).bodySmallIsCustom,
                                                                                  ),
                                                                            ),
                                                                            FFButtonWidget(
                                                                              onPressed: () {
                                                                                print('Button pressed ...');
                                                                              },
                                                                              text: itemItem.attending.contains(currentUserReference) ? 'going ✓' : 'i\'m going',
                                                                              options: FFButtonOptions(
                                                                                height: 36.0,
                                                                                padding: EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 8.0, 0.0),
                                                                                iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                                                                                color: itemItem.attending.contains(currentUserReference) ? FlutterFlowTheme.of(context).secondaryBackground : FlutterFlowTheme.of(context).primaryText,
                                                                                textStyle: TextStyle(
                                                                                  color: itemItem.attending.contains(currentUserReference) ? FlutterFlowTheme.of(context).primaryText : FlutterFlowTheme.of(context).secondaryBackground,
                                                                                ),
                                                                                borderRadius: BorderRadius.circular(20.0),
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ].divide(SizedBox(
                                                                              height: 4.0)),
                                                                    ),
                                                                  ),
                                                                ].divide(SizedBox(
                                                                    height:
                                                                        0.0)),
                                                              ),
                                                            ),
                                                          ),
                                                        );
                                                      },
                                                    );
                                                  },
                                                ),
                                              ].divide(SizedBox(height: 10.0)),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                      ),
                      if (communityDetailCommunityRecord.createdBy ==
                          currentUserReference)
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              16.0, 8.0, 16.0, 4.0),
                          child: FutureBuilder<List<JoinRequestsRecord>>(
                            future: queryJoinRequestsRecordOnce(
                              parent: widget!.communityRef,
                              queryBuilder: (joinRequestsRecord) =>
                                  joinRequestsRecord.where(
                                'status',
                                isEqualTo: InvitationStatus.pending.serialize(),
                              ),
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
                              List<JoinRequestsRecord>
                                  containerJoinRequestsRecordList =
                                  snapshot.data!;

                              return InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  logFirebaseEvent(
                                      'COMMUNITY_DETAIL_PAGE_Container_ON_TAP');
                                  logFirebaseEvent('Container_navigate_to');

                                  context.pushNamed(
                                    MembersWidget.routeName,
                                    queryParameters: {
                                      'community': serializeParam(
                                        communityDetailCommunityRecord,
                                        ParamType.Document,
                                      ),
                                    }.withoutNulls,
                                    extra: <String, dynamic>{
                                      'community':
                                          communityDetailCommunityRecord,
                                    },
                                  );
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    color:
                                        FlutterFlowTheme.of(context).secondary,
                                    borderRadius: BorderRadius.circular(12.0),
                                    border: Border.all(
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      width: 1.0,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        14.0, 10.0, 14.0, 10.0),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          (FFMainAxisAlignment.start)
                                              .flutterValue,
                                      crossAxisAlignment:
                                          (FFCrossAxisAlignment.center)
                                              .flutterValue,
                                      textBaseline: TextBaseline.alphabetic,
                                      children: [
                                        Icon(
                                          Icons.person_add_alt_1_outlined,
                                          color: FlutterFlowTheme.of(context)
                                              .primary,
                                          size: 18.0,
                                        ),
                                        Expanded(
                                          child: Text(
                                            'pending join requests · tap to review',
                                            style: FlutterFlowTheme.of(context)
                                                .bodySmall
                                                .override(
                                                  fontFamily:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodySmallFamily,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primaryText,
                                                  letterSpacing: 0.0,
                                                  useGoogleFonts:
                                                      !FlutterFlowTheme.of(
                                                              context)
                                                          .bodySmallIsCustom,
                                                ),
                                          ),
                                        ),
                                        if (containerJoinRequestsRecordList
                                                .length >
                                            0)
                                          Container(
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primary,
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                            ),
                                            child: Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      10.0, 4.0, 10.0, 4.0),
                                              child: Text(
                                                '${containerJoinRequestsRecordList.length.toString()} requests',
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .bodySmall
                                                    .override(
                                                      fontFamily:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodySmallFamily,
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .primaryText,
                                                      letterSpacing: 0.0,
                                                      useGoogleFonts:
                                                          !FlutterFlowTheme.of(
                                                                  context)
                                                              .bodySmallIsCustom,
                                                    ),
                                              ),
                                            ),
                                          ),
                                        Icon(
                                          Icons.chevron_right,
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          size: 18.0,
                                        ),
                                      ].divide(SizedBox(width: 8.0)),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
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
                              if (!(parentColumnMembersRecord != null))
                                Divider(
                                  height: 20.0,
                                  thickness: 1.0,
                                  color: FlutterFlowTheme.of(context).alternate,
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
                                            color: FlutterFlowTheme.of(context)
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
                              if (!(parentColumnMembersRecord != null) &&
                                  (communityDetailCommunityRecord.createdBy !=
                                      parentColumnMembersRecord?.userRef) &&
                                  (communityDetailCommunityRecord
                                              .communityType ==
                                          CommunityType.invite
                                      ? communityDetailCommunityRecord
                                          .invitedUsers
                                          .contains(currentUserReference)
                                      : true))
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      16.0, 8.0, 16.0, 12.0),
                                  child: FFButtonWidget(
                                    onPressed: (communityDetailCommunityRecord
                                                    .communityType ==
                                                CommunityType.closed
                                            ? (columnJoinRequestsRecord != null)
                                            : false)
                                        ? null
                                        : () async {
                                            logFirebaseEvent(
                                                'COMMUNITY_DETAIL_PAGE_JOIN_BTN_ON_TAP');
                                            logFirebaseEvent(
                                                'Button_backend_call');
                                            _model.host = await UserRecord
                                                .getDocumentOnce(
                                                    communityDetailCommunityRecord
                                                        .createdBy!);
                                            if (communityDetailCommunityRecord
                                                    .communityType ==
                                                CommunityType.open) {
                                              logFirebaseEvent(
                                                  'Button_backend_call');

                                              await MembersRecord.createDoc(
                                                      widget!.communityRef!)
                                                  .set(createMembersRecordData(
                                                userRef: currentUserReference,
                                                joinedAt: getCurrentTimestamp,
                                                role: 'member',
                                                notificationsEnabled: true,
                                              ));
                                              logFirebaseEvent(
                                                  'Button_backend_call');

                                              await widget!.communityRef!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'members':
                                                        FieldValue.increment(1),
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
                                                      '${currentUserDisplayName} has joined ${communityDetailCommunityRecord.name}',
                                                  notificationSound: 'default',
                                                  userRefs: [
                                                    communityDetailCommunityRecord
                                                        .createdBy!
                                                  ],
                                                  initialPageName:
                                                      'communityDetail',
                                                  parameterData: {
                                                    'communityRef':
                                                        widget!.communityRef,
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
                                                      '${currentUserDisplayName} has joined ${communityDetailCommunityRecord.name}',
                                                  sentBy: currentUserReference,
                                                  user:
                                                      communityDetailCommunityRecord
                                                          .createdBy,
                                                  notificationType:
                                                      'join Community',
                                                  seen: false,
                                                  community:
                                                      widget!.communityRef,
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
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    'You’ve joined ${communityDetailCommunityRecord.name} successfully!',
                                                    style: TextStyle(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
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
                                            } else if (communityDetailCommunityRecord
                                                    .communityType ==
                                                CommunityType.closed) {
                                              logFirebaseEvent(
                                                  'Button_backend_call');

                                              await JoinRequestsRecord
                                                      .createDoc(
                                                          widget!.communityRef!)
                                                  .set(
                                                      createJoinRequestsRecordData(
                                                userRef: currentUserReference,
                                                hostRef:
                                                    communityDetailCommunityRecord
                                                        .createdBy,
                                                createdAt: getCurrentTimestamp,
                                                status:
                                                    InvitationStatus.pending,
                                              ));
                                              if (_model.host!
                                                  .isNotificationEnabled) {
                                                logFirebaseEvent(
                                                    'Button_trigger_push_notification');
                                                triggerPushNotification(
                                                  notificationTitle:
                                                      'Join request',
                                                  notificationText:
                                                      '${currentUserDisplayName} sent request to join ${communityDetailCommunityRecord.name}',
                                                  notificationSound: 'default',
                                                  userRefs: [
                                                    communityDetailCommunityRecord
                                                        .createdBy!
                                                  ],
                                                  initialPageName:
                                                      'communityDetail',
                                                  parameterData: {
                                                    'communityRef':
                                                        widget!.communityRef,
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
                                                      '${currentUserDisplayName} sent request to join ${communityDetailCommunityRecord.name}',
                                                  sentBy: currentUserReference,
                                                  user:
                                                      communityDetailCommunityRecord
                                                          .createdBy,
                                                  notificationType:
                                                      'join request Community',
                                                  seen: false,
                                                  community:
                                                      widget!.communityRef,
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
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    'Request sent to ${communityDetailCommunityRecord.name} host',
                                                    style: TextStyle(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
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
                                            } else if (communityDetailCommunityRecord
                                                    .communityType ==
                                                CommunityType.invite) {
                                              logFirebaseEvent(
                                                  'Button_backend_call');

                                              await MembersRecord.createDoc(
                                                      widget!.communityRef!)
                                                  .set(createMembersRecordData(
                                                userRef: currentUserReference,
                                                joinedAt: getCurrentTimestamp,
                                                role: 'member',
                                                notificationsEnabled: true,
                                              ));
                                              logFirebaseEvent(
                                                  'Button_backend_call');

                                              await widget!.communityRef!
                                                  .update({
                                                ...mapToFirestore(
                                                  {
                                                    'members':
                                                        FieldValue.increment(1),
                                                    'invited_users':
                                                        FieldValue.arrayRemove([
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
                                                      '${currentUserDisplayName} has joined ${communityDetailCommunityRecord.name} from your invitation',
                                                  notificationSound: 'default',
                                                  userRefs: [
                                                    communityDetailCommunityRecord
                                                        .createdBy!
                                                  ],
                                                  initialPageName:
                                                      'communityDetail',
                                                  parameterData: {
                                                    'communityRef':
                                                        widget!.communityRef,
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
                                                      '${currentUserDisplayName} has joined ${communityDetailCommunityRecord.name} from your invitation',
                                                  sentBy: currentUserReference,
                                                  user:
                                                      communityDetailCommunityRecord
                                                          .createdBy,
                                                  notificationType:
                                                      'join Community',
                                                  seen: false,
                                                  community:
                                                      widget!.communityRef,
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
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    'You’ve joined ${communityDetailCommunityRecord.name} successfully!',
                                                    style: TextStyle(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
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
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      textStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .override(
                                            fontFamily:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmallFamily,
                                            color: FlutterFlowTheme.of(context)
                                                .primaryText,
                                            letterSpacing: 0.0,
                                            useGoogleFonts:
                                                !FlutterFlowTheme.of(context)
                                                    .titleSmallIsCustom,
                                          ),
                                      elevation: 0.0,
                                      borderRadius: BorderRadius.circular(40.0),
                                      disabledColor:
                                          FlutterFlowTheme.of(context).warning,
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
