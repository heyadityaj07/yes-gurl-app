import '/auth/base_auth_user_provider.dart';
import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/common_appbar_widget.dart';
import '/components/navbar_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/profile/logout/logout_widget.dart';
import 'dart:async';
import 'dart:math';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/permissions_util.dart';
import '/flutter_flow/revenue_cat_util.dart' as revenue_cat;
import '/index.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'profile_model.dart';
export 'profile_model.dart';

class ProfileWidget extends StatefulWidget {
  const ProfileWidget({super.key});

  static String routeName = 'profile';
  static String routePath = '/profile';

  @override
  State<ProfileWidget> createState() => _ProfileWidgetState();
}

class _ProfileWidgetState extends State<ProfileWidget>
    with TickerProviderStateMixin {
  late ProfileModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ProfileModel());

    logFirebaseEvent('screen_view', parameters: {'screen_name': 'profile'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('PROFILE_PAGE_profile_ON_INIT_STATE');
      logFirebaseEvent('profile_custom_action');
      unawaited(
        () async {
          await actions.logScreenView(
            getCurrentRoute(context) == '/'
                ? (loggedIn == true ? '/splashScreen' : '/login')
                : getCurrentRoute(context),
          );
        }(),
      );
      logFirebaseEvent('profile_wait__delay');
      await Future.delayed(
        Duration(
          milliseconds: 750,
        ),
      );
      logFirebaseEvent('profile_custom_action');
      unawaited(
        () async {
          await actions.recordUserActivity();
        }(),
      );
      logFirebaseEvent('profile_custom_action');
      unawaited(
        () async {
          _model.clubPrice = await actions.getClubPrice();
        }(),
      );
      if (valueOrDefault<bool>(currentUserDocument?.signup001Done, false) ==
          true) {
        if ((currentUserDisplayName != null && currentUserDisplayName != '') &&
            (valueOrDefault(currentUserDocument?.secondName, '') != null &&
                valueOrDefault(currentUserDocument?.secondName, '') != '')) {
          if (currentUserDocument?.dateOfBirth != null) {
            if (valueOrDefault(currentUserDocument?.city, '') != null &&
                valueOrDefault(currentUserDocument?.city, '') != '') {
              if (valueOrDefault(currentUserDocument?.relationshipStatus, '') !=
                      null &&
                  valueOrDefault(currentUserDocument?.relationshipStatus, '') !=
                      '') {
                if (valueOrDefault<bool>(
                        currentUserDocument?.childrenDone, false) ==
                    true) {
                  if (valueOrDefault(currentUserDocument?.displayImage, '') !=
                          null &&
                      valueOrDefault(currentUserDocument?.displayImage, '') !=
                          '') {
                    if (!valueOrDefault<bool>(
                        currentUserDocument?.privacyPolicy, false)) {
                      logFirebaseEvent('profile_navigate_to');

                      context.goNamed(SignUp008Widget.routeName);
                    } else if (valueOrDefault(currentUserDocument?.hear, '') ==
                            null ||
                        valueOrDefault(currentUserDocument?.hear, '') == '') {
                      logFirebaseEvent('profile_navigate_to');

                      context.goNamed(Signup008aWidget.routeName);
                    } else if (valueOrDefault(
                                currentUserDocument?.personalityType, '') ==
                            null ||
                        valueOrDefault(
                                currentUserDocument?.personalityType, '') ==
                            '') {
                      logFirebaseEvent('profile_navigate_to');

                      context.goNamed(SignUp009Widget.routeName);
                    }
                  } else {
                    logFirebaseEvent('profile_navigate_to');

                    context.goNamed(SignUp007Widget.routeName);
                  }
                } else {
                  logFirebaseEvent('profile_navigate_to');

                  context.goNamed(SignUp006Widget.routeName);
                }
              } else {
                logFirebaseEvent('profile_navigate_to');

                context.goNamed(SignUp005Widget.routeName);
              }
            } else {
              logFirebaseEvent('profile_navigate_to');

              context.goNamed(SignUp004Widget.routeName);
            }
          } else {
            logFirebaseEvent('profile_navigate_to');

            context.goNamed(SignUp003Widget.routeName);
          }
        } else {
          logFirebaseEvent('profile_navigate_to');

          context.goNamed(SignUp002Widget.routeName);
        }
      } else {
        logFirebaseEvent('profile_navigate_to');

        context.goNamed(SignUp001Widget.routeName);
      }

      logFirebaseEvent('profile_backend_call');

      await currentUserReference!.update({
        ...mapToFirestore(
          {
            'offline_user_time': FieldValue.delete(),
          },
        ),
      });
      if (await getPermissionStatus(notificationsPermission)) {
        logFirebaseEvent('profile_backend_call');

        await currentUserReference!.update(createUserRecordData(
          isNotificationEnabled: true,
        ));
      }
      if (valueOrDefault<bool>(
              currentUserDocument?.isNotificationEnabled, false) ==
          true) {
        logFirebaseEvent('profile_custom_action');
        await actions.receiveNotification();
      }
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
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    // On page dispose action.
    () async {
      logFirebaseEvent('PROFILE_PAGE_profile_ON_DISPOSE');
      if (loggedIn) {
        logFirebaseEvent('profile_backend_call');

        await currentUserReference!.update(createUserRecordData(
          offlineUserTime: getCurrentTimestamp,
        ));
      }
    }();

    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
          title: wrapWithModel(
            model: _model.commonAppbarModel,
            updateCallback: () => safeSetState(() {}),
            child: CommonAppbarWidget(),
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
                child: Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(16.0, 10.0, 16.0, 12.0),
                  child: SingleChildScrollView(
                    primary: false,
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment:
                              (FFMainAxisAlignment.start).flutterValue,
                          crossAxisAlignment:
                              (FFCrossAxisAlignment.start).flutterValue,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Expanded(
                              child: InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  logFirebaseEvent(
                                      'PROFILE_PAGE_Container_56fzc0xy_ON_TAP');
                                  logFirebaseEvent('Container_navigate_to');

                                  context.pushNamed(
                                    PotentialMatchesProfileWidget.routeName,
                                    queryParameters: {
                                      'userRef': serializeParam(
                                        currentUserReference,
                                        ParamType.DocumentReference,
                                      ),
                                      'throughUserProfile': serializeParam(
                                        'yes',
                                        ParamType.String,
                                      ),
                                    }.withoutNulls,
                                  );
                                },
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(16.0),
                                  child: Container(
                                    width: 100.0,
                                    height: 100.0,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(16.0),
                                    ),
                                    child: AuthUserStreamWidget(
                                      builder: (context) => Container(
                                        width: 100.0,
                                        height: 100.0,
                                        child: custom_widgets.ImageView(
                                          width: 100.0,
                                          height: 100.0,
                                          imagePath: valueOrDefault(
                                              currentUserDocument?.displayImage,
                                              ''),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    16.0, 0.0, 0.0, 0.0),
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      (FFMainAxisAlignment.center).flutterValue,
                                  crossAxisAlignment:
                                      (FFCrossAxisAlignment.start).flutterValue,
                                  textBaseline: TextBaseline.alphabetic,
                                  children: [
                                    AuthUserStreamWidget(
                                      builder: (context) => Text(
                                        currentUserDisplayName,
                                        style: FlutterFlowTheme.of(context)
                                            .displaySmall
                                            .override(
                                              fontFamily:
                                                  FlutterFlowTheme.of(context)
                                                      .displaySmallFamily,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              fontSize: 30.0,
                                              letterSpacing: 0.0,
                                              useGoogleFonts:
                                                  !FlutterFlowTheme.of(context)
                                                      .displaySmallIsCustom,
                                            ),
                                      ),
                                    ),
                                    InkWell(
                                      splashColor: Colors.transparent,
                                      focusColor: Colors.transparent,
                                      hoverColor: Colors.transparent,
                                      highlightColor: Colors.transparent,
                                      onTap: () async {
                                        logFirebaseEvent(
                                            'PROFILE_PAGE_Stack_tvfwsc01_ON_TAP');
                                        logFirebaseEvent(
                                            'Container_navigate_to');

                                        context.pushNamed(
                                          TestSummaryWidget.routeName,
                                          queryParameters: {
                                            'isFromProfile': serializeParam(
                                              true,
                                              ParamType.bool,
                                            ),
                                            'userRef': serializeParam(
                                              currentUserReference,
                                              ParamType.DocumentReference,
                                            ),
                                          }.withoutNulls,
                                        );
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .primary,
                                          borderRadius:
                                              BorderRadius.circular(16.0),
                                        ),
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  8.0, 4.0, 8.0, 4.0),
                                          child: AuthUserStreamWidget(
                                            builder: (context) => Text(
                                              valueOrDefault(
                                                  currentUserDocument
                                                      ?.personalityType,
                                                  ''),
                                              style: FlutterFlowTheme.of(
                                                      context)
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
                                                    fontWeight: FontWeight.w600,
                                                    useGoogleFonts:
                                                        !FlutterFlowTheme.of(
                                                                context)
                                                            .bodySmallIsCustom,
                                                  ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    InkWell(
                                      splashColor: Colors.transparent,
                                      focusColor: Colors.transparent,
                                      hoverColor: Colors.transparent,
                                      highlightColor: Colors.transparent,
                                      onTap: () async {
                                        logFirebaseEvent(
                                            'PROFILE_PAGE_Container_torcw0mx_ON_TAP');
                                        logFirebaseEvent('Text_navigate_to');

                                        context.pushNamed(
                                          PotentialMatchesProfileWidget
                                              .routeName,
                                          queryParameters: {
                                            'userRef': serializeParam(
                                              currentUserReference,
                                              ParamType.DocumentReference,
                                            ),
                                            'throughUserProfile':
                                                serializeParam(
                                              'yes',
                                              ParamType.String,
                                            ),
                                          }.withoutNulls,
                                        );
                                      },
                                      child: Text(
                                        'view your profile',
                                        style: FlutterFlowTheme.of(context)
                                            .bodyLarge
                                            .override(
                                              fontFamily:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyLargeFamily,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .accent4,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w600,
                                              useGoogleFonts:
                                                  !FlutterFlowTheme.of(context)
                                                      .bodyLargeIsCustom,
                                            ),
                                      ),
                                    ),
                                  ].divide(SizedBox(height: 6.0)),
                                ),
                              ),
                            ),
                          ].divide(SizedBox(width: 8.0)),
                        ),
                        if (!((valueOrDefault<bool>(
                                        currentUserDocument?.isPromptPass,
                                        false) ==
                                    true) ||
                                ((valueOrDefault(currentUserDocument?.prompt1answer, '') !=
                                            null &&
                                        valueOrDefault(currentUserDocument?.prompt1answer, '') !=
                                            '') &&
                                    (valueOrDefault(
                                            currentUserDocument?.prompt1answer,
                                            '') !=
                                        ''))) ||
                            !((valueOrDefault<bool>(
                                        currentUserDocument?.isInterestPass,
                                        false) ==
                                    true) ||
                                ((valueOrDefault(currentUserDocument?.interest1, '') !=
                                            null &&
                                        valueOrDefault(
                                                currentUserDocument?.interest1,
                                                '') !=
                                            '') &&
                                    (valueOrDefault(currentUserDocument?.interest1, '') !=
                                        ''))))
                          AuthUserStreamWidget(
                            builder: (context) => InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                logFirebaseEvent(
                                    'PROFILE_PAGE_Container_ON_TAP');
                                logFirebaseEvent('Container_navigate_to');

                                context.pushNamed(ProfileEditWidget.routeName);
                              },
                              child: Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(context).secondary,
                                  borderRadius: BorderRadius.circular(16.0),
                                  border: Border.all(
                                    color:
                                        FlutterFlowTheme.of(context).secondary,
                                    width: 0.0,
                                  ),
                                ),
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
                                    textBaseline: TextBaseline.alphabetic,
                                    children: [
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
                                          Container(
                                            width: 44.0,
                                            height: 44.0,
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryBackground,
                                              shape: BoxShape.circle,
                                            ),
                                            alignment:
                                                AlignmentDirectional(0.0, 0.0),
                                            child: Icon(
                                              Icons.auto_awesome,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .accent4,
                                              size: 24.0,
                                            ),
                                          ),
                                          Expanded(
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
                                                Text(
                                                  'nearly there',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .titleLarge
                                                      .override(
                                                        fontFamily:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleLargeFamily,
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primaryText,
                                                        letterSpacing: 0.0,
                                                        useGoogleFonts:
                                                            !FlutterFlowTheme
                                                                    .of(context)
                                                                .titleLargeIsCustom,
                                                      ),
                                                ),
                                                Text(
                                                  'finish your profile so women can get to know the real you',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyLarge
                                                      .override(
                                                        fontFamily:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyLargeFamily,
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primaryText,
                                                        letterSpacing: 0.0,
                                                        useGoogleFonts:
                                                            !FlutterFlowTheme
                                                                    .of(context)
                                                                .bodyLargeIsCustom,
                                                      ),
                                                ),
                                              ].divide(SizedBox(height: 4.0)),
                                            ),
                                          ),
                                        ].divide(SizedBox(width: 12.0)),
                                      ),
                                      if (!((valueOrDefault<bool>(
                                                      currentUserDocument
                                                          ?.isPromptPass,
                                                      false) ==
                                                  true) ||
                                              ((valueOrDefault(currentUserDocument?.prompt1answer, '') != null &&
                                                      valueOrDefault(
                                                              currentUserDocument
                                                                  ?.prompt1answer,
                                                              '') !=
                                                          '') &&
                                                  (valueOrDefault(
                                                          currentUserDocument
                                                              ?.prompt1answer,
                                                          '') !=
                                                      ''))) ||
                                          !((valueOrDefault<bool>(
                                                      currentUserDocument
                                                          ?.isInterestPass,
                                                      false) ==
                                                  true) ||
                                              ((valueOrDefault(currentUserDocument?.interest1, '') != null &&
                                                      valueOrDefault(
                                                              currentUserDocument
                                                                  ?.interest1,
                                                              '') !=
                                                          '') &&
                                                  (valueOrDefault(currentUserDocument?.interest1, '') != ''))))
                                        LinearPercentIndicator(
                                          percent: () {
                                            if (((valueOrDefault<bool>(currentUserDocument?.isPromptPass, false) == true) ||
                                                    ((valueOrDefault(currentUserDocument?.prompt1answer, '') != null && valueOrDefault(currentUserDocument?.prompt1answer, '') != '') &&
                                                        (valueOrDefault(currentUserDocument?.prompt1answer, '') !=
                                                            ''))) &&
                                                ((valueOrDefault<bool>(currentUserDocument?.isInterestPass, false) == true) ||
                                                    ((valueOrDefault(currentUserDocument?.interest1, '') != null &&
                                                            valueOrDefault(currentUserDocument?.interest1, '') !=
                                                                '') &&
                                                        (valueOrDefault(currentUserDocument?.interest1, '') !=
                                                            '')))) {
                                              return 1.0;
                                            } else if (((valueOrDefault<bool>(currentUserDocument?.isPromptPass, false) == true) ||
                                                    ((valueOrDefault(currentUserDocument?.prompt1answer, '') != null &&
                                                            valueOrDefault(currentUserDocument?.prompt1answer, '') !=
                                                                '') &&
                                                        (valueOrDefault(currentUserDocument?.prompt1answer, '') !=
                                                            ''))) ||
                                                ((valueOrDefault<bool>(currentUserDocument?.isInterestPass, false) == true) ||
                                                    ((valueOrDefault(currentUserDocument?.interest1, '') != null &&
                                                            valueOrDefault(currentUserDocument?.interest1, '') != '') &&
                                                        (valueOrDefault(currentUserDocument?.interest1, '') != '')))) {
                                              return 0.9;
                                            } else {
                                              return 0.8;
                                            }
                                          }(),
                                          animation: false,
                                          animateFromLastPercent: true,
                                          progressColor: Color(0xFFA8204F),
                                          backgroundColor:
                                              FlutterFlowTheme.of(context)
                                                  .alternate,
                                          barRadius: Radius.circular(16.0),
                                          padding: EdgeInsets.zero,
                                        ),
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            (FFMainAxisAlignment.spaceBetween)
                                                .flutterValue,
                                        crossAxisAlignment:
                                            (FFCrossAxisAlignment.center)
                                                .flutterValue,
                                        textBaseline: TextBaseline.alphabetic,
                                        children: [
                                          Text(
                                            '${() {
                                              if (((valueOrDefault<bool>(currentUserDocument?.isPromptPass, false) == true) ||
                                                      ((valueOrDefault(currentUserDocument?.prompt1answer, '') != null && valueOrDefault(currentUserDocument?.prompt1answer, '') != '') &&
                                                          (valueOrDefault(currentUserDocument?.prompt1answer, '') !=
                                                              ''))) &&
                                                  ((valueOrDefault<bool>(currentUserDocument?.isInterestPass, false) == true) ||
                                                      ((valueOrDefault(currentUserDocument?.interest1, '') != null &&
                                                              valueOrDefault(currentUserDocument?.interest1, '') !=
                                                                  '') &&
                                                          (valueOrDefault(currentUserDocument?.interest1, '') !=
                                                              '')))) {
                                                return 100;
                                              } else if (((valueOrDefault<bool>(currentUserDocument?.isPromptPass, false) == true) ||
                                                      ((valueOrDefault(currentUserDocument?.prompt1answer, '') != null &&
                                                              valueOrDefault(currentUserDocument?.prompt1answer, '') !=
                                                                  '') &&
                                                          (valueOrDefault(currentUserDocument?.prompt1answer, '') !=
                                                              ''))) ||
                                                  ((valueOrDefault<bool>(currentUserDocument?.isInterestPass, false) ==
                                                          true) ||
                                                      ((valueOrDefault(currentUserDocument?.interest1, '') != null &&
                                                              valueOrDefault(currentUserDocument?.interest1, '') != '') &&
                                                          (valueOrDefault(currentUserDocument?.interest1, '') != '')))) {
                                                return 90;
                                              } else {
                                                return 80;
                                              }
                                            }().toString()}% done',
                                            style: FlutterFlowTheme.of(context)
                                                .titleSmall
                                                .override(
                                                  fontFamily:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleSmallFamily,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primaryText,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.w600,
                                                  useGoogleFonts:
                                                      !FlutterFlowTheme.of(
                                                              context)
                                                          .titleSmallIsCustom,
                                                ),
                                          ),
                                          Align(
                                            alignment:
                                                AlignmentDirectional(1.0, 0.0),
                                            child: Text(
                                              'finish profile',
                                              style: FlutterFlowTheme.of(
                                                      context)
                                                  .titleSmall
                                                  .override(
                                                    fontFamily:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .titleSmallFamily,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .accent4,
                                                    letterSpacing: 0.0,
                                                    useGoogleFonts:
                                                        !FlutterFlowTheme.of(
                                                                context)
                                                            .titleSmallIsCustom,
                                                  ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ].divide(SizedBox(height: 8.0)),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        if (((valueOrDefault<bool>(
                                        currentUserDocument?.isPromptPass,
                                        false) ==
                                    true) ||
                                ((valueOrDefault(currentUserDocument?.prompt1answer, '') !=
                                            null &&
                                        valueOrDefault(currentUserDocument?.prompt1answer, '') !=
                                            '') &&
                                    (valueOrDefault(
                                            currentUserDocument?.prompt1answer,
                                            '') !=
                                        ''))) &&
                            ((valueOrDefault<bool>(
                                        currentUserDocument?.isInterestPass,
                                        false) ==
                                    true) ||
                                ((valueOrDefault(currentUserDocument?.interest1, '') !=
                                            null &&
                                        valueOrDefault(
                                                currentUserDocument?.interest1,
                                                '') !=
                                            '') &&
                                    (valueOrDefault(currentUserDocument?.interest1, '') !=
                                        ''))))
                          AuthUserStreamWidget(
                            builder: (context) => Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color:
                                    FlutterFlowTheme.of(context).customColor1,
                                borderRadius: BorderRadius.circular(16.0),
                                border: Border.all(
                                  color: Colors.transparent,
                                  width: 0.0,
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(16.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      (FFMainAxisAlignment.start).flutterValue,
                                  crossAxisAlignment:
                                      (FFCrossAxisAlignment.center)
                                          .flutterValue,
                                  textBaseline: TextBaseline.alphabetic,
                                  children: [
                                    Container(
                                      width: 44.0,
                                      height: 44.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                        shape: BoxShape.circle,
                                      ),
                                      alignment: AlignmentDirectional(0.0, 0.0),
                                      child: Icon(
                                        Icons.star_rounded,
                                        color: FlutterFlowTheme.of(context)
                                            .accent4,
                                        size: 24.0,
                                      ),
                                    ),
                                    Expanded(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.max,
                                        crossAxisAlignment:
                                            (FFCrossAxisAlignment.start)
                                                .flutterValue,
                                        textBaseline: TextBaseline.alphabetic,
                                        children: [
                                          Text(
                                            'yes gurl club',
                                            style: FlutterFlowTheme.of(context)
                                                .titleMedium
                                                .override(
                                                  fontFamily:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleMediumFamily,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primaryText,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.bold,
                                                  useGoogleFonts:
                                                      !FlutterFlowTheme.of(
                                                              context)
                                                          .titleMediumIsCustom,
                                                ),
                                          ),
                                          Text(
                                            'try it for ${valueOrDefault<String>(
                                              _model.clubPrice,
                                              '0',
                                            )}',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyLarge
                                                .override(
                                                  fontFamily:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyLargeFamily,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primaryText,
                                                  letterSpacing: 0.0,
                                                  useGoogleFonts:
                                                      !FlutterFlowTheme.of(
                                                              context)
                                                          .bodyLargeIsCustom,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    FFButtonWidget(
                                      onPressed: () async {
                                        logFirebaseEvent(
                                            'PROFILE_PAGE_TAKE_A_LOOK_BTN_ON_TAP');
                                        if (valueOrDefault<bool>(
                                                currentUserDocument
                                                    ?.isSubscriptionActive,
                                                false) ||
                                            revenue_cat.hasActiveSubscription) {
                                          logFirebaseEvent(
                                              'Button_navigate_to');

                                          context.goNamed(
                                              BabesClubWidget.routeName);
                                        } else {
                                          logFirebaseEvent(
                                              'Button_custom_action');
                                          await actions
                                              .syncUserSubscriptionAndClubStatus();
                                          if (valueOrDefault<bool>(
                                                  currentUserDocument
                                                      ?.isSubscriptionActive,
                                                  false) ||
                                              revenue_cat
                                                  .hasActiveSubscription) {
                                            logFirebaseEvent(
                                                'Button_navigate_to');

                                            context.goNamed(
                                                BabesClubWidget.routeName);
                                          } else {
                                            logFirebaseEvent(
                                                'Button_navigate_to');

                                            context.pushNamed(
                                                JoinClubWidget.routeName);
                                          }
                                        }
                                      },
                                      text: 'take a look',
                                      options: FFButtonOptions(
                                        height: 40.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 0.0, 16.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        textStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .override(
                                              fontFamily:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmallFamily,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryBackground,
                                              fontSize: 14.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w500,
                                              useGoogleFonts:
                                                  !FlutterFlowTheme.of(context)
                                                      .titleSmallIsCustom,
                                            ),
                                        borderSide: BorderSide(
                                          color: Colors.transparent,
                                          width: 1.0,
                                        ),
                                        borderRadius:
                                            BorderRadius.circular(40.0),
                                      ),
                                    ),
                                  ].divide(SizedBox(width: 12.0)),
                                ),
                              ),
                            ),
                          ),
                        Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 12.0, 0.0, 0.0),
                              child: InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  logFirebaseEvent(
                                      'PROFILE_PAGE_Container_1u2ur7rn_ON_TAP');
                                  logFirebaseEvent('Container_navigate_to');

                                  context.pushNamed(
                                    ProfileEditWidget.routeName,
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
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(0.0),
                                    border: Border.all(
                                      color: Colors.transparent,
                                      width: 0.0,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            8.0, 0.0, 0.0, 0.0),
                                        child: Icon(
                                          Icons.account_circle_outlined,
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          size: 24.0,
                                        ),
                                      ),
                                      Expanded(
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  12.0, 0.0, 0.0, 0.0),
                                          child: Text(
                                            'edit profile',
                                            style: FlutterFlowTheme.of(context)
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
                                      ),
                                      Icon(
                                        Icons.chevron_right,
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryText,
                                        size: 24.0,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            Divider(
                              height: 24.0,
                              thickness: 1.0,
                              color: FlutterFlowTheme.of(context).alternate,
                            ),
                            InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                logFirebaseEvent(
                                    'PROFILE_PAGE_Container_jem5oegf_ON_TAP');
                                logFirebaseEvent('Container_navigate_to');

                                context.pushNamed(
                                    ProfilePreferencesWidget.routeName);
                              },
                              child: Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(0.0),
                                  border: Border.all(
                                    color: Colors.transparent,
                                    width: 0.0,
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          8.0, 0.0, 0.0, 0.0),
                                      child: Icon(
                                        Icons.tag_faces,
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        size: 24.0,
                                      ),
                                    ),
                                    Expanded(
                                      child: Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            12.0, 0.0, 0.0, 0.0),
                                        child: Text(
                                          'preferences',
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMediumFamily,
                                                letterSpacing: 0.0,
                                                useGoogleFonts:
                                                    !FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMediumIsCustom,
                                              ),
                                        ),
                                      ),
                                    ),
                                    Icon(
                                      Icons.chevron_right,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      size: 24.0,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Divider(
                              height: 24.0,
                              thickness: 1.0,
                              color: FlutterFlowTheme.of(context).alternate,
                            ),
                            InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                logFirebaseEvent(
                                    'PROFILE_PAGE_Container_x92bvok3_ON_TAP');
                                logFirebaseEvent('Container_navigate_to');

                                context
                                    .pushNamed(ProfileSettingsWidget.routeName);
                              },
                              child: Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(0.0),
                                  border: Border.all(
                                    color: Colors.transparent,
                                    width: 0.0,
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          8.0, 0.0, 0.0, 0.0),
                                      child: Icon(
                                        Icons.settings_outlined,
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        size: 24.0,
                                      ),
                                    ),
                                    Expanded(
                                      child: Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            12.0, 0.0, 0.0, 0.0),
                                        child: Text(
                                          'settings & feedback',
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMediumFamily,
                                                letterSpacing: 0.0,
                                                useGoogleFonts:
                                                    !FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMediumIsCustom,
                                              ),
                                        ),
                                      ),
                                    ),
                                    Icon(
                                      Icons.chevron_right,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      size: 24.0,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Divider(
                              height: 24.0,
                              thickness: 1.0,
                              color: FlutterFlowTheme.of(context).alternate,
                            ),
                          ].divide(SizedBox(height: 4.0)),
                        ),
                        Builder(
                          builder: (context) => InkWell(
                            splashColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () async {
                              logFirebaseEvent(
                                  'PROFILE_PAGE_Container_dydnp3py_ON_TAP');
                              logFirebaseEvent('Container_alert_dialog');
                              await showDialog(
                                context: context,
                                builder: (dialogContext) {
                                  return Dialog(
                                    elevation: 0,
                                    insetPadding: EdgeInsets.zero,
                                    backgroundColor: Colors.transparent,
                                    alignment: AlignmentDirectional(0.0, 0.0)
                                        .resolve(Directionality.of(context)),
                                    child: GestureDetector(
                                      onTap: () {
                                        FocusScope.of(dialogContext).unfocus();
                                        FocusManager.instance.primaryFocus
                                            ?.unfocus();
                                      },
                                      child: LogoutWidget(),
                                    ),
                                  );
                                },
                              );
                            },
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: FlutterFlowTheme.of(context)
                                    .secondaryBackground,
                                borderRadius: BorderRadius.circular(999.0),
                                border: Border.all(
                                  color: FlutterFlowTheme.of(context).accent3,
                                  width: 1.5,
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    8.0, 12.0, 8.0, 12.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Expanded(
                                      child: Align(
                                        alignment:
                                            AlignmentDirectional(0.0, 0.0),
                                        child: Text(
                                          'sign out',
                                          style: FlutterFlowTheme.of(context)
                                              .bodyLarge
                                              .override(
                                                fontFamily:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyLargeFamily,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                                letterSpacing: 0.0,
                                                useGoogleFonts:
                                                    !FlutterFlowTheme.of(
                                                            context)
                                                        .bodyLargeIsCustom,
                                              ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ].divide(SizedBox(height: 12.0)),
                    ),
                  ),
                ),
              ),
              wrapWithModel(
                model: _model.navbarModel,
                updateCallback: () => safeSetState(() {}),
                child: NavbarWidget(
                  index: 0,
                ),
              ),
            ],
          ).animateOnPageLoad(animationsMap['columnOnPageLoadAnimation']!),
        ),
      ),
    );
  }
}
