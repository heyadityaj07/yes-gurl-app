import '/auth/base_auth_user_provider.dart';
import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/chat/pausealert/pausealert_widget.dart';
import '/components/common_appbar_widget.dart';
import '/components/navbar_widget.dart';
import '/components/no_match_widget.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/link_up/link_up_message/link_up_message_widget.dart';
import 'dart:async';
import 'dart:math';
import 'dart:ui';
import '/actions/actions.dart' as action_blocks;
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'potential_connections_model.dart';
export 'potential_connections_model.dart';

class PotentialConnectionsWidget extends StatefulWidget {
  const PotentialConnectionsWidget({super.key});

  static String routeName = 'potentialConnections';
  static String routePath = '/potentialConnections';

  @override
  State<PotentialConnectionsWidget> createState() =>
      _PotentialConnectionsWidgetState();
}

class _PotentialConnectionsWidgetState extends State<PotentialConnectionsWidget>
    with TickerProviderStateMixin {
  late PotentialConnectionsModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PotentialConnectionsModel());

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'potentialConnections'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('POTENTIAL_CONNECTIONS_potentialConnectio');
      logFirebaseEvent('potentialConnections_custom_action');
      unawaited(
        () async {
          await actions.logScreenView(
            getCurrentRoute(context) == '/'
                ? (loggedIn == true ? '/splashScreen' : '/login')
                : getCurrentRoute(context),
          );
        }(),
      );
      logFirebaseEvent('potentialConnections_update_app_state');
      FFAppState().isScreenActive = true;
      safeSetState(() {});
      logFirebaseEvent('potentialConnections_custom_action');
      unawaited(
        () async {
          await actions.recordUserActivity();
        }(),
      );
      logFirebaseEvent('potentialConnections_action_block');
      await action_blocks.notificationRequest(context);
      safeSetState(() {});
      if (valueOrDefault<bool>(currentUserDocument?.isDeactivated, false) ==
          false) {
        logFirebaseEvent('potentialConnections_backend_call');
        _model.currentUserDoc =
            await UserRecord.getDocumentOnce(currentUserReference!);
        logFirebaseEvent('potentialConnections_backend_call');

        await currentUserReference!.update({
          ...createUserRecordData(
            potentialProfileRead: false,
          ),
          ...mapToFirestore(
            {
              'offline_user_time': FieldValue.delete(),
            },
          ),
        });
        if (currentUserReference != null) {
          if ((valueOrDefault(currentUserDocument?.updatedTime, '') ==
                  dateTimeFormat("MMM d, yyyy", getCurrentTimestamp)) &&
              ((currentUserDocument?.todayUserList?.toList() ?? []).length >
                  0)) {
            logFirebaseEvent('potentialConnections_custom_action');
            _model.todayuserList = await actions.getMatchingTodayUserProfiles(
              (currentUserDocument?.todayUserList?.toList() ?? []).toList(),
              _model.currentUserDoc,
            );
            logFirebaseEvent('potentialConnections_update_page_state');
            _model.userList =
                _model.todayuserList!.toList().cast<DocumentReference>();
            safeSetState(() {});
          } else {
            logFirebaseEvent('potentialConnections_backend_call');
            _model.potentialConnection =
                await FetchUsersPotentialConnectionsCall.call(
              token: currentJwtToken,
            );

            if ((_model.potentialConnection?.succeeded ?? true)) {
              logFirebaseEvent('potentialConnections_update_app_state');

              FFAppState().update(() {});
              logFirebaseEvent('potentialConnections_update_page_state');
              _model.userList =
                  (currentUserDocument?.todayUserList?.toList() ?? [])
                      .toList()
                      .cast<DocumentReference>();
              safeSetState(() {});
            }
          }

          logFirebaseEvent('potentialConnections_rebuild_page');
          safeSetState(() {});
        }
      }
      logFirebaseEvent('potentialConnections_update_page_state');
      _model.isLoading = false;
      safeSetState(() {});
    });

    animationsMap.addAll({
      'columnOnPageLoadAnimation': AnimationInfo(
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
      'containerOnPageLoadAnimation1': AnimationInfo(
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
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    // On page dispose action.
    () async {
      logFirebaseEvent('POTENTIAL_CONNECTIONS_potentialConnectio');
      logFirebaseEvent('potentialConnections_backend_call');

      await currentUserReference!.update(createUserRecordData(
        offlineUserTime: getCurrentTimestamp,
      ));
      logFirebaseEvent('potentialConnections_update_app_state');
      FFAppState().isScreenActive = false;
      safeSetState(() {});
    }();

    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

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
          title: Container(
            width: double.infinity,
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
              child: wrapWithModel(
                model: _model.commonAppbarModel,
                updateCallback: () => safeSetState(() {}),
                child: CommonAppbarWidget(),
              ),
            ),
          ),
          actions: [],
          centerTitle: true,
          elevation: 0.0,
        ),
        body: SafeArea(
          top: true,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Expanded(
                child: Container(
                  height: MediaQuery.sizeOf(context).height * 0.5,
                  decoration: BoxDecoration(),
                  child: Builder(
                    builder: (context) {
                      if (valueOrDefault<bool>(
                              currentUserDocument?.isDeactivated, false) ==
                          false) {
                        return SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    15.0, 12.0, 15.0, 0.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Expanded(
                                      child: Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            12.0, 0.0, 0.0, 0.0),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'potential connections',
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .displaySmall
                                                      .override(
                                                        fontFamily:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .displaySmallFamily,
                                                        fontSize: 25.0,
                                                        letterSpacing: 1.0,
                                                        useGoogleFonts:
                                                            !FlutterFlowTheme
                                                                    .of(context)
                                                                .displaySmallIsCustom,
                                                      ),
                                            ),
                                            Text(
                                              '${_model.userList.where((e) => (currentUserDocument?.blockedUsers?.toList() ?? []).contains(e) == false).toList().length.toString()} new today · refreshes tomorrow',
                                              style: FlutterFlowTheme.of(
                                                      context)
                                                  .bodyMedium
                                                  .override(
                                                    fontFamily:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMediumFamily,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .secondaryText,
                                                    fontSize: 14.0,
                                                    letterSpacing: 0.0,
                                                    useGoogleFonts:
                                                        !FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMediumIsCustom,
                                                  ),
                                            ),
                                          ],
                                        ).animateOnPageLoad(animationsMap[
                                            'columnOnPageLoadAnimation']!),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 8.0),
                                child: Container(
                                  decoration: BoxDecoration(),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(),
                                        child: Visibility(
                                          visible: ((currentUserDocument
                                                              ?.todayUserList
                                                              ?.toList() ??
                                                          [])
                                                      .length !=
                                                  0) &&
                                              ((valueOrDefault<bool>(
                                                          currentUserDocument
                                                              ?.hideProfile,
                                                          false) !=
                                                      null) &&
                                                  (valueOrDefault<bool>(
                                                          currentUserDocument
                                                              ?.hideProfile,
                                                          false) ==
                                                      false)),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              if ((valueOrDefault<bool>(
                                                          currentUserDocument
                                                              ?.isPromptPass,
                                                          false) ==
                                                      true) &&
                                                  (valueOrDefault<bool>(
                                                          currentUserDocument
                                                              ?.isInterestPass,
                                                          false) ==
                                                      true))
                                                Divider(
                                                  height: 15.0,
                                                  thickness: 1.0,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .alternate,
                                                ),
                                              StreamBuilder<
                                                  List<AdvertisementRecord>>(
                                                stream: FFAppState()
                                                    .potentialAdvertise(
                                                  uniqueQueryKey:
                                                      'potentialAdvertise',
                                                  requestFn: () =>
                                                      queryAdvertisementRecord(
                                                    queryBuilder:
                                                        (advertisementRecord) =>
                                                            advertisementRecord
                                                                .orderBy(
                                                                    'created_at',
                                                                    descending:
                                                                        true),
                                                  ),
                                                ),
                                                builder: (context, snapshot) {
                                                  // Customize what your widget looks like when it's loading.
                                                  if (!snapshot.hasData) {
                                                    return Center(
                                                      child:
                                                          LinearProgressIndicator(
                                                        color:
                                                            Color(0xFFFE99AB),
                                                      ),
                                                    );
                                                  }
                                                  List<AdvertisementRecord>
                                                      potentialConenctionCursolAdvertisementRecordList =
                                                      snapshot.data!;

                                                  return custom_widgets
                                                      .PotentialConenctionCursol(
                                                    width: double.infinity,
                                                    height: 160.0,
                                                    advertisements:
                                                        potentialConenctionCursolAdvertisementRecordList,
                                                  ).animateOnPageLoad(animationsMap[
                                                      'containerOnPageLoadAnimation1']!);
                                                },
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      SingleChildScrollView(
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            if (valueOrDefault<bool>(
                                                    currentUserDocument
                                                        ?.hideProfile,
                                                    false) !=
                                                false)
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 15.0, 0.0, 0.0),
                                                child: Container(
                                                  width: double.infinity,
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .secondaryBackground,
                                                  ),
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(
                                                                20.0,
                                                                135.0,
                                                                20.0,
                                                                0.0),
                                                    child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      children: [
                                                        Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      0.0,
                                                                      0.0,
                                                                      0.0,
                                                                      30.0),
                                                          child: Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .center,
                                                            children: [
                                                              Align(
                                                                alignment:
                                                                    AlignmentDirectional(
                                                                        0.0,
                                                                        0.0),
                                                                child: Stack(
                                                                  alignment:
                                                                      AlignmentDirectional(
                                                                          0.0,
                                                                          0.1),
                                                                  children: [
                                                                    Opacity(
                                                                      opacity:
                                                                          0.6,
                                                                      child:
                                                                          Align(
                                                                        alignment: AlignmentDirectional(
                                                                            0.0,
                                                                            0.0),
                                                                        child:
                                                                            FaIcon(
                                                                          FaIconData(const IconData(
                                                                              /* solidCircle */ 0xf111,
                                                                              fontFamily: 'FontAwesomeSolid',
                                                                              fontPackage: 'font_awesome_flutter')),
                                                                          color:
                                                                              FlutterFlowTheme.of(context).primary,
                                                                          size:
                                                                              55.0,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    Icon(
                                                                      Icons
                                                                          .do_disturb_sharp,
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .primaryText,
                                                                      size:
                                                                          50.0,
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        Text(
                                                          'you\'re in hiding',
                                                          textAlign:
                                                              TextAlign.center,
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .displaySmall
                                                              .override(
                                                                fontFamily: FlutterFlowTheme.of(
                                                                        context)
                                                                    .displaySmallFamily,
                                                                fontSize: 27.0,
                                                                letterSpacing:
                                                                    1.0,
                                                                useGoogleFonts:
                                                                    !FlutterFlowTheme.of(
                                                                            context)
                                                                        .displaySmallIsCustom,
                                                              ),
                                                        ),
                                                        Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      0.0,
                                                                      10.0,
                                                                      0.0,
                                                                      0.0),
                                                          child: RichText(
                                                            textScaler:
                                                                MediaQuery.of(
                                                                        context)
                                                                    .textScaler,
                                                            text: TextSpan(
                                                              children: [
                                                                TextSpan(
                                                                  text:
                                                                      'you can\'t see any potential connections, and they can\'t see you, because you\'ve hiden your profile',
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        fontFamily:
                                                                            FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        useGoogleFonts:
                                                                            !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                                                                      ),
                                                                )
                                                              ],
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMedium
                                                                  .override(
                                                                    fontFamily:
                                                                        FlutterFlowTheme.of(context)
                                                                            .bodyMediumFamily,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    useGoogleFonts:
                                                                        !FlutterFlowTheme.of(context)
                                                                            .bodyMediumIsCustom,
                                                                  ),
                                                            ),
                                                            textAlign: TextAlign
                                                                .center,
                                                          ),
                                                        ),
                                                        Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      0.0,
                                                                      30.0,
                                                                      0.0,
                                                                      0.0),
                                                          child: FFButtonWidget(
                                                            onPressed:
                                                                () async {
                                                              logFirebaseEvent(
                                                                  'POTENTIAL_CONNECTIONS_showProfile_ON_TAP');
                                                              logFirebaseEvent(
                                                                  'showProfile_backend_call');

                                                              await currentUserReference!
                                                                  .update(
                                                                      createUserRecordData(
                                                                hideProfile:
                                                                    false,
                                                              ));
                                                              logFirebaseEvent(
                                                                  'showProfile_backend_call');
                                                              _model.potentialConnectionshide =
                                                                  await FetchUsersPotentialConnectionsCall
                                                                      .call(
                                                                token:
                                                                    currentJwtToken,
                                                              );

                                                              if ((_model
                                                                      .potentialConnectionshide
                                                                      ?.succeeded ??
                                                                  true)) {
                                                                logFirebaseEvent(
                                                                    'showProfile_update_app_state');

                                                                FFAppState()
                                                                    .update(
                                                                        () {});
                                                                logFirebaseEvent(
                                                                    'showProfile_update_page_state');
                                                                _model
                                                                    .userList = (currentUserDocument
                                                                            ?.todayUserList
                                                                            ?.toList() ??
                                                                        [])
                                                                    .toList()
                                                                    .cast<
                                                                        DocumentReference>();
                                                                safeSetState(
                                                                    () {});
                                                              }
                                                              logFirebaseEvent(
                                                                  'showProfile_update_app_state');

                                                              safeSetState(
                                                                  () {});

                                                              safeSetState(
                                                                  () {});
                                                            },
                                                            text:
                                                                'show my profile',
                                                            options:
                                                                FFButtonOptions(
                                                              width: double
                                                                  .infinity,
                                                              height: 45.0,
                                                              padding:
                                                                  EdgeInsets
                                                                      .all(0.0),
                                                              iconPadding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          0.0,
                                                                          0.0,
                                                                          0.0),
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .primary,
                                                              textStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .override(
                                                                        fontFamily:
                                                                            FlutterFlowTheme.of(context).titleSmallFamily,
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .primaryText,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        useGoogleFonts:
                                                                            !FlutterFlowTheme.of(context).titleSmallIsCustom,
                                                                      ),
                                                              elevation: 0.0,
                                                              borderSide:
                                                                  BorderSide(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primary,
                                                                width: 2.0,
                                                              ),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          40.0),
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            if ((valueOrDefault<bool>(
                                                        currentUserDocument
                                                            ?.isPromptPass,
                                                        false) !=
                                                    true) ||
                                                (valueOrDefault<bool>(
                                                        currentUserDocument
                                                            ?.isInterestPass,
                                                        false) !=
                                                    true))
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 15.0, 0.0, 0.0),
                                                child: Container(
                                                  width: double.infinity,
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .secondaryBackground,
                                                  ),
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(
                                                                20.0,
                                                                135.0,
                                                                20.0,
                                                                0.0),
                                                    child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      children: [
                                                        Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      0.0,
                                                                      0.0,
                                                                      0.0,
                                                                      30.0),
                                                          child: Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .center,
                                                            children: [
                                                              Align(
                                                                alignment:
                                                                    AlignmentDirectional(
                                                                        0.0,
                                                                        0.0),
                                                                child: Stack(
                                                                  alignment:
                                                                      AlignmentDirectional(
                                                                          0.0,
                                                                          0.1),
                                                                  children: [
                                                                    Opacity(
                                                                      opacity:
                                                                          0.6,
                                                                      child:
                                                                          Align(
                                                                        alignment: AlignmentDirectional(
                                                                            0.49,
                                                                            1.25),
                                                                        child:
                                                                            FaIcon(
                                                                          FaIconData(const IconData(
                                                                              /* solidCircle */ 0xf111,
                                                                              fontFamily: 'FontAwesomeSolid',
                                                                              fontPackage: 'font_awesome_flutter')),
                                                                          color:
                                                                              FlutterFlowTheme.of(context).primary,
                                                                          size:
                                                                              55.0,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    Icon(
                                                                      Icons
                                                                          .error_outline_sharp,
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .primaryText,
                                                                      size:
                                                                          50.0,
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        Text(
                                                          'you\'re almost there',
                                                          textAlign:
                                                              TextAlign.center,
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .displaySmall
                                                              .override(
                                                                fontFamily: FlutterFlowTheme.of(
                                                                        context)
                                                                    .displaySmallFamily,
                                                                fontSize: 27.0,
                                                                letterSpacing:
                                                                    1.0,
                                                                useGoogleFonts:
                                                                    !FlutterFlowTheme.of(
                                                                            context)
                                                                        .displaySmallIsCustom,
                                                              ),
                                                        ),
                                                        Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      20.0,
                                                                      10.0,
                                                                      20.0,
                                                                      0.0),
                                                          child: RichText(
                                                            textScaler:
                                                                MediaQuery.of(
                                                                        context)
                                                                    .textScaler,
                                                            text: TextSpan(
                                                              children: [
                                                                TextSpan(
                                                                  text:
                                                                      'you can\'t see any potential connections because your profile is incomplete',
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        fontFamily:
                                                                            FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        useGoogleFonts:
                                                                            !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                                                                      ),
                                                                )
                                                              ],
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMedium
                                                                  .override(
                                                                    fontFamily:
                                                                        FlutterFlowTheme.of(context)
                                                                            .bodyMediumFamily,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    useGoogleFonts:
                                                                        !FlutterFlowTheme.of(context)
                                                                            .bodyMediumIsCustom,
                                                                  ),
                                                            ),
                                                            textAlign: TextAlign
                                                                .center,
                                                          ),
                                                        ),
                                                        Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      0.0,
                                                                      30.0,
                                                                      0.0,
                                                                      0.0),
                                                          child: FFButtonWidget(
                                                            onPressed:
                                                                () async {
                                                              logFirebaseEvent(
                                                                  'POTENTIAL_CONNECTIONS_completeProfile_ON');
                                                              logFirebaseEvent(
                                                                  'completeProfile_navigate_to');

                                                              context.pushNamed(
                                                                  ProfileEditWidget
                                                                      .routeName);
                                                            },
                                                            text:
                                                                'complete my profile',
                                                            options:
                                                                FFButtonOptions(
                                                              width: double
                                                                  .infinity,
                                                              height: 45.0,
                                                              padding:
                                                                  EdgeInsets
                                                                      .all(0.0),
                                                              iconPadding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          0.0,
                                                                          0.0,
                                                                          0.0),
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .primary,
                                                              textStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .override(
                                                                        fontFamily:
                                                                            FlutterFlowTheme.of(context).titleSmallFamily,
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .primaryText,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        useGoogleFonts:
                                                                            !FlutterFlowTheme.of(context).titleSmallIsCustom,
                                                                      ),
                                                              elevation: 0.0,
                                                              borderSide:
                                                                  BorderSide(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primary,
                                                                width: 2.0,
                                                              ),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          40.0),
                                                              hoverColor: Color(
                                                                  0xC6FE99AB),
                                                              hoverBorderSide:
                                                                  BorderSide(
                                                                color: Color(
                                                                    0xC6FE99AB),
                                                                width: 2.0,
                                                              ),
                                                              hoverTextColor:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .accent1,
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            if ((valueOrDefault<bool>(
                                                        currentUserDocument
                                                            ?.hideProfile,
                                                        false) !=
                                                    true) &&
                                                ((valueOrDefault<bool>(
                                                            currentUserDocument
                                                                ?.isPromptPass,
                                                            false) ==
                                                        true) &&
                                                    (valueOrDefault<bool>(
                                                            currentUserDocument
                                                                ?.isInterestPass,
                                                            false) ==
                                                        true)) &&
                                                !_model.isLoading)
                                              Container(
                                                width: double.infinity,
                                                decoration: BoxDecoration(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .secondaryBackground,
                                                ),
                                                child: Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 4.0, 16.0, 5.0),
                                                  child: Builder(
                                                    builder: (context) {
                                                      final users = _model
                                                          .userList
                                                          .where((e) =>
                                                              (currentUserDocument
                                                                          ?.blockedUsers
                                                                          ?.toList() ??
                                                                      [])
                                                                  .contains(
                                                                      e) ==
                                                              false)
                                                          .toList();
                                                      if (users.isEmpty) {
                                                        return Center(
                                                          child: Container(
                                                            width:
                                                                double.infinity,
                                                            height: 400.0,
                                                            child:
                                                                NoMatchWidget(),
                                                          ),
                                                        );
                                                      }

                                                      return Column(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: List.generate(
                                                            users.length,
                                                            (usersIndex) {
                                                          final usersItem =
                                                              users[usersIndex];
                                                          return StreamBuilder<
                                                              UserRecord>(
                                                            stream: UserRecord
                                                                .getDocument(
                                                                    usersItem),
                                                            builder: (context,
                                                                snapshot) {
                                                              // Customize what your widget looks like when it's loading.
                                                              if (!snapshot
                                                                  .hasData) {
                                                                return Center(
                                                                  child:
                                                                      SizedBox(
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
                                                                  snapshot
                                                                      .data!;

                                                              return InkWell(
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
                                                                      'POTENTIAL_CONNECTIONS_Container_m4yy73c7');
                                                                  if (containerUserRecord
                                                                          .isDeactivated ==
                                                                      true) {
                                                                    logFirebaseEvent(
                                                                        'Container_bottom_sheet');
                                                                    await showModalBottomSheet(
                                                                      isScrollControlled:
                                                                          true,
                                                                      backgroundColor:
                                                                          Colors
                                                                              .transparent,
                                                                      enableDrag:
                                                                          false,
                                                                      context:
                                                                          context,
                                                                      builder:
                                                                          (context) {
                                                                        return GestureDetector(
                                                                          onTap:
                                                                              () {
                                                                            FocusScope.of(context).unfocus();
                                                                            FocusManager.instance.primaryFocus?.unfocus();
                                                                          },
                                                                          child:
                                                                              Padding(
                                                                            padding:
                                                                                MediaQuery.viewInsetsOf(context),
                                                                            child:
                                                                                LinkUpMessageWidget(
                                                                              description: 'They\'ve paused their account',
                                                                              title: '  ',
                                                                            ),
                                                                          ),
                                                                        );
                                                                      },
                                                                    ).then((value) =>
                                                                        safeSetState(
                                                                            () {}));
                                                                  } else {
                                                                    if ((currentUserDocument?.messageSent?.toList() ??
                                                                            [])
                                                                        .contains(
                                                                            usersItem)) {
                                                                      logFirebaseEvent(
                                                                          'Container_show_snack_bar');
                                                                      ScaffoldMessenger.of(
                                                                              context)
                                                                          .showSnackBar(
                                                                        SnackBar(
                                                                          content:
                                                                              Text(
                                                                            'You\'ve already reached out to this profile',
                                                                            style:
                                                                                TextStyle(
                                                                              color: FlutterFlowTheme.of(context).primaryText,
                                                                            ),
                                                                          ),
                                                                          duration:
                                                                              Duration(milliseconds: 4000),
                                                                          backgroundColor:
                                                                              FlutterFlowTheme.of(context).secondary,
                                                                        ),
                                                                      );
                                                                    } else {
                                                                      logFirebaseEvent(
                                                                          'Container_navigate_to');

                                                                      context
                                                                          .pushNamed(
                                                                        PotentialMatchesProfileWidget
                                                                            .routeName,
                                                                        queryParameters:
                                                                            {
                                                                          'userRef':
                                                                              serializeParam(
                                                                            usersItem,
                                                                            ParamType.DocumentReference,
                                                                          ),
                                                                        }.withoutNulls,
                                                                      );
                                                                    }
                                                                  }
                                                                },
                                                                child: Material(
                                                                  color: Colors
                                                                      .transparent,
                                                                  elevation:
                                                                      0.0,
                                                                  shape:
                                                                      RoundedRectangleBorder(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            16.0),
                                                                  ),
                                                                  child:
                                                                      Container(
                                                                    width: MediaQuery.sizeOf(context)
                                                                            .width *
                                                                        1.0,
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryBackground,
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              16.0),
                                                                    ),
                                                                    child:
                                                                        Visibility(
                                                                      visible: (functions.getRecommendation(containerUserRecord.personalityType, valueOrDefault(currentUserDocument?.personalityType, '')).toString() ==
                                                                              '0') ||
                                                                          (functions.getRecommendation(containerUserRecord.personalityType, valueOrDefault(currentUserDocument?.personalityType, '')).toString() ==
                                                                              '1'),
                                                                      child:
                                                                          Padding(
                                                                        padding: EdgeInsetsDirectional.fromSTEB(
                                                                            0.0,
                                                                            12.0,
                                                                            0.0,
                                                                            12.0),
                                                                        child:
                                                                            Column(
                                                                          mainAxisSize:
                                                                              MainAxisSize.max,
                                                                          crossAxisAlignment:
                                                                              CrossAxisAlignment.start,
                                                                          children: [
                                                                            if (functions.isValidUrl(containerUserRecord.displayImage) ??
                                                                                true)
                                                                              ClipRRect(
                                                                                borderRadius: BorderRadius.circular(16.0),
                                                                                child: Container(
                                                                                  decoration: BoxDecoration(
                                                                                    borderRadius: BorderRadius.circular(16.0),
                                                                                  ),
                                                                                  child: Stack(
                                                                                    alignment: AlignmentDirectional(-1.0, -1.0),
                                                                                    children: [
                                                                                      if ((currentUserDocument?.messageSent?.toList() ?? []).contains(usersItem))
                                                                                        Container(
                                                                                          decoration: BoxDecoration(),
                                                                                          child: Stack(
                                                                                            alignment: AlignmentDirectional(1.0, -1.0),
                                                                                            children: [
                                                                                              if (containerUserRecord.displayImage != null && containerUserRecord.displayImage != '')
                                                                                                Opacity(
                                                                                                  opacity: 0.6,
                                                                                                  child: Container(
                                                                                                    width: MediaQuery.sizeOf(context).width * 1.0,
                                                                                                    height: 200.0,
                                                                                                    child: custom_widgets.ImageView(
                                                                                                      width: MediaQuery.sizeOf(context).width * 1.0,
                                                                                                      height: 200.0,
                                                                                                      imagePath: containerUserRecord.displayImage,
                                                                                                    ),
                                                                                                  ),
                                                                                                ),
                                                                                              Align(
                                                                                                alignment: AlignmentDirectional(1.0, -1.0),
                                                                                                child: Padding(
                                                                                                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 12.0, 0.0),
                                                                                                  child: Container(
                                                                                                    decoration: BoxDecoration(
                                                                                                      color: FlutterFlowTheme.of(context).primaryText,
                                                                                                      borderRadius: BorderRadius.circular(20.0),
                                                                                                    ),
                                                                                                    child: Padding(
                                                                                                      padding: EdgeInsetsDirectional.fromSTEB(12.0, 6.0, 12.0, 6.0),
                                                                                                      child: Text(
                                                                                                        'messaged',
                                                                                                        style: FlutterFlowTheme.of(context).bodySmall.override(
                                                                                                              fontFamily: FlutterFlowTheme.of(context).bodySmallFamily,
                                                                                                              color: FlutterFlowTheme.of(context).secondaryBackground,
                                                                                                              letterSpacing: 0.0,
                                                                                                              useGoogleFonts: !FlutterFlowTheme.of(context).bodySmallIsCustom,
                                                                                                            ),
                                                                                                      ),
                                                                                                    ),
                                                                                                  ),
                                                                                                ),
                                                                                              ),
                                                                                            ],
                                                                                          ),
                                                                                        ),
                                                                                      if (!(currentUserDocument?.messageSent?.toList() ?? []).contains(usersItem))
                                                                                        Align(
                                                                                          alignment: AlignmentDirectional(0.0, 0.0),
                                                                                          child: Container(
                                                                                            decoration: BoxDecoration(),
                                                                                            child: Container(
                                                                                              width: MediaQuery.sizeOf(context).width * 1.0,
                                                                                              height: 200.0,
                                                                                              child: custom_widgets.ImageView(
                                                                                                width: MediaQuery.sizeOf(context).width * 1.0,
                                                                                                height: 200.0,
                                                                                                imagePath: containerUserRecord.displayImage,
                                                                                              ),
                                                                                            ),
                                                                                          ),
                                                                                        ),
                                                                                    ],
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            Padding(
                                                                              padding: EdgeInsetsDirectional.fromSTEB(0.0, 16.0, 0.0, 0.0),
                                                                              child: Text(
                                                                                containerUserRecord.displayName,
                                                                                style: FlutterFlowTheme.of(context).headlineSmall.override(
                                                                                      fontFamily: FlutterFlowTheme.of(context).headlineSmallFamily,
                                                                                      color: (currentUserDocument?.messageSent?.toList() ?? []).contains(usersItem) ? Color(0x8357636C) : FlutterFlowTheme.of(context).primaryText,
                                                                                      letterSpacing: 0.0,
                                                                                      useGoogleFonts: !FlutterFlowTheme.of(context).headlineSmallIsCustom,
                                                                                    ),
                                                                              ),
                                                                            ),
                                                                            Padding(
                                                                              padding: EdgeInsetsDirectional.fromSTEB(0.0, 4.0, 0.0, 0.0),
                                                                              child: Row(
                                                                                mainAxisSize: MainAxisSize.max,
                                                                                children: [
                                                                                  Container(
                                                                                    width: 12.0,
                                                                                    height: 12.0,
                                                                                    decoration: BoxDecoration(
                                                                                      color: () {
                                                                                        if (functions.getRecommendation(containerUserRecord.personalityType, valueOrDefault(currentUserDocument?.personalityType, '')).toString() == '0') {
                                                                                          return FlutterFlowTheme.of(context).primary;
                                                                                        } else if (functions.getRecommendation(containerUserRecord.personalityType, valueOrDefault(currentUserDocument?.personalityType, '')).toString() == '1') {
                                                                                          return FlutterFlowTheme.of(context).secondary;
                                                                                        } else {
                                                                                          return FlutterFlowTheme.of(context).tertiary;
                                                                                        }
                                                                                      }(),
                                                                                      shape: BoxShape.circle,
                                                                                    ),
                                                                                  ),
                                                                                  Padding(
                                                                                    padding: EdgeInsetsDirectional.fromSTEB(10.0, 0.0, 0.0, 0.0),
                                                                                    child: Text(
                                                                                      () {
                                                                                        if (functions.getRecommendation(containerUserRecord.personalityType, valueOrDefault(currentUserDocument?.personalityType, '')).toString() == '0') {
                                                                                          return 'compatible';
                                                                                        } else if (functions.getRecommendation(containerUserRecord.personalityType, valueOrDefault(currentUserDocument?.personalityType, '')).toString() == '1') {
                                                                                          return 'possible';
                                                                                        } else {
                                                                                          return 'try your luck';
                                                                                        }
                                                                                      }(),
                                                                                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                                            fontFamily: FlutterFlowTheme.of(context).bodyMediumFamily,
                                                                                            color: (currentUserDocument?.messageSent?.toList() ?? []).contains(usersItem) ? Color(0x8357636C) : FlutterFlowTheme.of(context).primaryText,
                                                                                            letterSpacing: 0.0,
                                                                                            useGoogleFonts: !FlutterFlowTheme.of(context).bodyMediumIsCustom,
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
                                                                  ),
                                                                ),
                                                              ).animateOnPageLoad(
                                                                  animationsMap[
                                                                      'containerOnPageLoadAnimation2']!);
                                                            },
                                                          );
                                                        }),
                                                      );
                                                    },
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
                            ],
                          ),
                        );
                      } else {
                        return AuthUserStreamWidget(
                          builder: (context) => wrapWithModel(
                            model: _model.pausealertModel,
                            updateCallback: () => safeSetState(() {}),
                            child: PausealertWidget(
                              name: currentUserDisplayName,
                            ),
                          ),
                        );
                      }
                    },
                  ),
                ),
              ),
              wrapWithModel(
                model: _model.navbarModel,
                updateCallback: () => safeSetState(() {}),
                child: NavbarWidget(
                  index: 1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
