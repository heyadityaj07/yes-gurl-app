import '/auth/base_auth_user_provider.dart';
import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/activitycard_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/profile/hide_profile/hide_profile_widget.dart';
import '/profile/profile_section_heading/profile_section_heading_widget.dart';
import '/profile/prompt_answer_card/prompt_answer_card_widget.dart';
import 'dart:async';
import 'dart:math';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'profile_edit_model.dart';
export 'profile_edit_model.dart';

class ProfileEditWidget extends StatefulWidget {
  const ProfileEditWidget({super.key});

  static String routeName = 'profileEdit';
  static String routePath = '/profileEdit';

  @override
  State<ProfileEditWidget> createState() => _ProfileEditWidgetState();
}

class _ProfileEditWidgetState extends State<ProfileEditWidget>
    with TickerProviderStateMixin {
  late ProfileEditModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ProfileEditModel());

    logFirebaseEvent('screen_view', parameters: {'screen_name': 'profileEdit'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('PROFILE_EDIT_profileEdit_ON_INIT_STATE');
      logFirebaseEvent('profileEdit_custom_action');
      unawaited(
        () async {
          await actions.logScreenView(
            getCurrentRoute(context) == '/'
                ? (loggedIn == true ? '/splashScreen' : '/login')
                : getCurrentRoute(context),
          );
        }(),
      );
    });

    _model.bioTextController ??= TextEditingController(
        text: valueOrDefault(currentUserDocument?.bio, ''));
    _model.bioFocusNode ??= FocusNode();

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
          leading: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(15.0, 0.0, 0.0, 0.0),
            child: FlutterFlowIconButton(
              borderColor: Colors.transparent,
              borderRadius: 30.0,
              buttonSize: 40.0,
              icon: Icon(
                Icons.arrow_back_ios,
                color: FlutterFlowTheme.of(context).primaryText,
                size: 30.0,
              ),
              onPressed: () async {
                logFirebaseEvent('PROFILE_EDIT_arrow_back_ios_ICN_ON_TAP');
                logFirebaseEvent('IconButton_navigate_back');
                context.safePop();
              },
            ),
          ),
          title: Text(
            'yes gurl',
            style: FlutterFlowTheme.of(context).displaySmall.override(
                  fontFamily: FlutterFlowTheme.of(context).displaySmallFamily,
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
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(15.0, 12.0, 15.0, 0.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          'edit profile',
                          style: FlutterFlowTheme.of(context)
                              .displaySmall
                              .override(
                                fontFamily: FlutterFlowTheme.of(context)
                                    .displaySmallFamily,
                                fontSize: 25.0,
                                letterSpacing: 1.0,
                                useGoogleFonts: !FlutterFlowTheme.of(context)
                                    .displaySmallIsCustom,
                              ),
                        ),
                      ),
                      FlutterFlowIconButton(
                        borderColor: Colors.transparent,
                        borderRadius: 20.0,
                        buttonSize: 40.0,
                        fillColor: FlutterFlowTheme.of(context).primary,
                        icon: Icon(
                          Icons.remove_red_eye,
                          color: FlutterFlowTheme.of(context).primaryText,
                          size: 24.0,
                        ),
                        onPressed: () async {
                          logFirebaseEvent(
                              'PROFILE_EDIT_remove_red_eye_ICN_ON_TAP');
                          logFirebaseEvent('IconButton_navigate_to');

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
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment:
                            (FFMainAxisAlignment.start).flutterValue,
                        crossAxisAlignment:
                            (FFCrossAxisAlignment.center).flutterValue,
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
                                    'PROFILE_EDIT_Container_q97hkw7g_ON_TAP');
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
                                borderRadius: BorderRadius.circular(20.0),
                                child: Container(
                                  width: 100.0,
                                  height: 100.0,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20.0),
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
                                    'one photo is all you need. your personality does the rest',
                                    maxLines: 2,
                                    style: FlutterFlowTheme.of(context)
                                        .bodySmall
                                        .override(
                                          fontFamily:
                                              FlutterFlowTheme.of(context)
                                                  .bodySmallFamily,
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryText,
                                          fontSize: 14.0,
                                          letterSpacing: 0.0,
                                          useGoogleFonts:
                                              !FlutterFlowTheme.of(context)
                                                  .bodySmallIsCustom,
                                        ),
                                  ),
                                  InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'PROFILE_EDIT_PAGE_Container_ON_TAP');
                                      logFirebaseEvent('Container_navigate_to');

                                      context.pushNamed(
                                          ProfileEditMyPhotoWidget.routeName);
                                    },
                                    child: Container(
                                      height: 32.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                        borderRadius:
                                            BorderRadius.circular(20.0),
                                        border: Border.all(
                                          color: FlutterFlowTheme.of(context)
                                              .alternate,
                                          width: 1.5,
                                        ),
                                      ),
                                      alignment: AlignmentDirectional(0.0, 0.0),
                                      child: Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            12.0, 0.0, 12.0, 0.0),
                                        child: Text(
                                          'change photo',
                                          textAlign: TextAlign.center,
                                          style: FlutterFlowTheme.of(context)
                                              .labelSmall
                                              .override(
                                                fontFamily:
                                                    FlutterFlowTheme.of(context)
                                                        .labelSmallFamily,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                                fontSize: 13.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w600,
                                                useGoogleFonts:
                                                    !FlutterFlowTheme.of(
                                                            context)
                                                        .labelSmallIsCustom,
                                              ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ].divide(SizedBox(height: 6.0)),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          if (!((valueOrDefault<bool>(
                                          currentUserDocument?.isPromptPass,
                                          false) ==
                                      true) ||
                                  ((valueOrDefault(currentUserDocument?.prompt1answer, '') !=
                                              null &&
                                          valueOrDefault(
                                                  currentUserDocument
                                                      ?.prompt1answer,
                                                  '') !=
                                              '') &&
                                      (valueOrDefault(currentUserDocument?.prompt1answer, '') !=
                                          ''))) ||
                              !((valueOrDefault<bool>(
                                          currentUserDocument?.isInterestPass,
                                          false) ==
                                      true) ||
                                  ((valueOrDefault(currentUserDocument?.interest1, '') !=
                                              null &&
                                          valueOrDefault(currentUserDocument?.interest1, '') !=
                                              '') &&
                                      (valueOrDefault(
                                              currentUserDocument?.interest1,
                                              '') !=
                                          ''))))
                            AuthUserStreamWidget(
                              builder: (context) => Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(context).secondary,
                                  borderRadius: BorderRadius.circular(20.0),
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
                                        ],
                                      ),
                                    ].divide(SizedBox(height: 8.0)),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 24.0, 0.0, 0.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment:
                              (FFMainAxisAlignment.start).flutterValue,
                          crossAxisAlignment:
                              (FFCrossAxisAlignment.start).flutterValue,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.spaceBetween)
                                      .flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.center).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Expanded(
                                  child: AuthUserStreamWidget(
                                    builder: (context) => wrapWithModel(
                                      model: _model.profileSectionHeadingModel1,
                                      updateCallback: () => safeSetState(() {}),
                                      child: ProfileSectionHeadingWidget(
                                        title: 'prompts',
                                        todo: !((valueOrDefault<bool>(
                                                    currentUserDocument
                                                        ?.isPromptPass,
                                                    false) ==
                                                true) ||
                                            ((valueOrDefault(
                                                            currentUserDocument
                                                                ?.prompt1answer,
                                                            '') !=
                                                        null &&
                                                    valueOrDefault(
                                                            currentUserDocument
                                                                ?.prompt1answer,
                                                            '') !=
                                                        '') &&
                                                (valueOrDefault(
                                                        currentUserDocument
                                                            ?.prompt1answer,
                                                        '') !=
                                                    ''))),
                                        showEdit: (valueOrDefault<bool>(
                                                    currentUserDocument
                                                        ?.isPromptPass,
                                                    false) ==
                                                true) ||
                                            ((valueOrDefault(
                                                            currentUserDocument
                                                                ?.prompt1answer,
                                                            '') !=
                                                        null &&
                                                    valueOrDefault(
                                                            currentUserDocument
                                                                ?.prompt1answer,
                                                            '') !=
                                                        '') &&
                                                (valueOrDefault(
                                                        currentUserDocument
                                                            ?.prompt1answer,
                                                        '') !=
                                                    '')),
                                        editAction: () async {
                                          logFirebaseEvent(
                                              'PROFILE_EDIT_ProfileSectionHeading_CALLB');
                                          logFirebaseEvent(
                                              'ProfileSectionHeading_navigate_to');

                                          context.pushNamed(
                                              ProfileEditPromptsWidget
                                                  .routeName);
                                        },
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            if (!((valueOrDefault<bool>(
                                        currentUserDocument?.isPromptPass,
                                        false) ==
                                    true) ||
                                ((valueOrDefault(
                                                currentUserDocument
                                                    ?.prompt1answer,
                                                '') !=
                                            null &&
                                        valueOrDefault(
                                                currentUserDocument
                                                    ?.prompt1answer,
                                                '') !=
                                            '') &&
                                    (valueOrDefault(
                                            currentUserDocument?.prompt1answer,
                                            '') !=
                                        ''))))
                              AuthUserStreamWidget(
                                builder: (context) => Text(
                                  'show off your personality by answering these prompts',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: FlutterFlowTheme.of(context)
                                            .bodyMediumFamily,
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryText,
                                        letterSpacing: 0.0,
                                        useGoogleFonts:
                                            !FlutterFlowTheme.of(context)
                                                .bodyMediumIsCustom,
                                      ),
                                ),
                              ),
                            if (!((valueOrDefault<bool>(
                                        currentUserDocument?.isPromptPass,
                                        false) ==
                                    true) ||
                                ((valueOrDefault(
                                                currentUserDocument
                                                    ?.prompt1answer,
                                                '') !=
                                            null &&
                                        valueOrDefault(
                                                currentUserDocument
                                                    ?.prompt1answer,
                                                '') !=
                                            '') &&
                                    (valueOrDefault(
                                            currentUserDocument?.prompt1answer,
                                            '') !=
                                        ''))))
                              AuthUserStreamWidget(
                                builder: (context) => FFButtonWidget(
                                  onPressed: () async {
                                    logFirebaseEvent(
                                        'PROFILE_EDIT_ADD_YOUR_PROMPTS_BTN_ON_TAP');
                                    logFirebaseEvent('Button_navigate_to');

                                    context.pushNamed(
                                        ProfileEditPromptsWidget.routeName);
                                  },
                                  text: 'add your prompts',
                                  options: FFButtonOptions(
                                    width: double.infinity,
                                    height: 45.0,
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 0.0),
                                    iconPadding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 0.0),
                                    color: FlutterFlowTheme.of(context).primary,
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
                                  ),
                                ),
                              ),
                            if ((valueOrDefault<bool>(
                                        currentUserDocument?.isPromptPass,
                                        false) ==
                                    true) ||
                                ((valueOrDefault(
                                                currentUserDocument
                                                    ?.prompt1answer,
                                                '') !=
                                            null &&
                                        valueOrDefault(
                                                currentUserDocument
                                                    ?.prompt1answer,
                                                '') !=
                                            '') &&
                                    (valueOrDefault(
                                            currentUserDocument?.prompt1answer,
                                            '') !=
                                        '')))
                              AuthUserStreamWidget(
                                builder: (context) => Column(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      (FFMainAxisAlignment.start).flutterValue,
                                  crossAxisAlignment:
                                      (FFCrossAxisAlignment.center)
                                          .flutterValue,
                                  textBaseline: TextBaseline.alphabetic,
                                  children: [
                                    if ((valueOrDefault(
                                                    currentUserDocument
                                                        ?.prompt1answer,
                                                    '') !=
                                                null &&
                                            valueOrDefault(
                                                    currentUserDocument
                                                        ?.prompt1answer,
                                                    '') !=
                                                '') &&
                                        (valueOrDefault(
                                                currentUserDocument
                                                    ?.prompt1answer,
                                                '') !=
                                            ''))
                                      wrapWithModel(
                                        model: _model.promptAnswerCardModel1,
                                        updateCallback: () =>
                                            safeSetState(() {}),
                                        child: PromptAnswerCardWidget(
                                          question: valueOrDefault(
                                              currentUserDocument
                                                  ?.prompt1question,
                                              ''),
                                          answer: valueOrDefault(
                                              currentUserDocument
                                                  ?.prompt1answer,
                                              ''),
                                        ),
                                      ),
                                    if ((valueOrDefault(
                                                    currentUserDocument
                                                        ?.prompt2nswer,
                                                    '') !=
                                                null &&
                                            valueOrDefault(
                                                    currentUserDocument
                                                        ?.prompt2nswer,
                                                    '') !=
                                                '') &&
                                        (valueOrDefault(
                                                currentUserDocument
                                                    ?.prompt2nswer,
                                                '') !=
                                            ''))
                                      wrapWithModel(
                                        model: _model.promptAnswerCardModel2,
                                        updateCallback: () =>
                                            safeSetState(() {}),
                                        child: PromptAnswerCardWidget(
                                          question: valueOrDefault(
                                              currentUserDocument
                                                  ?.prompt2question,
                                              ''),
                                          answer: valueOrDefault(
                                              currentUserDocument?.prompt2nswer,
                                              ''),
                                        ),
                                      ),
                                    if ((valueOrDefault(
                                                    currentUserDocument
                                                        ?.prompt3answer,
                                                    '') !=
                                                null &&
                                            valueOrDefault(
                                                    currentUserDocument
                                                        ?.prompt3answer,
                                                    '') !=
                                                '') &&
                                        (valueOrDefault(
                                                currentUserDocument
                                                    ?.prompt3answer,
                                                '') !=
                                            ''))
                                      wrapWithModel(
                                        model: _model.promptAnswerCardModel3,
                                        updateCallback: () =>
                                            safeSetState(() {}),
                                        child: PromptAnswerCardWidget(
                                          question: valueOrDefault(
                                              currentUserDocument
                                                  ?.prompt3question,
                                              ''),
                                          answer: valueOrDefault(
                                              currentUserDocument
                                                  ?.prompt3answer,
                                              ''),
                                        ),
                                      ),
                                  ].divide(SizedBox(height: 8.0)),
                                ),
                              ),
                          ].divide(SizedBox(height: 10.0)),
                        ),
                      ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 24.0, 0.0, 0.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment:
                              (FFMainAxisAlignment.start).flutterValue,
                          crossAxisAlignment:
                              (FFCrossAxisAlignment.start).flutterValue,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.spaceBetween)
                                      .flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.center).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Expanded(
                                  child: AuthUserStreamWidget(
                                    builder: (context) => wrapWithModel(
                                      model: _model.profileSectionHeadingModel2,
                                      updateCallback: () => safeSetState(() {}),
                                      child: ProfileSectionHeadingWidget(
                                        title: 'we should go offline for',
                                        todo: !((valueOrDefault<bool>(
                                                    currentUserDocument
                                                        ?.isInterestPass,
                                                    false) ==
                                                true) ||
                                            ((valueOrDefault(
                                                            currentUserDocument
                                                                ?.interest1,
                                                            '') !=
                                                        null &&
                                                    valueOrDefault(
                                                            currentUserDocument
                                                                ?.interest1,
                                                            '') !=
                                                        '') &&
                                                (valueOrDefault(
                                                        currentUserDocument
                                                            ?.interest1,
                                                        '') !=
                                                    ''))),
                                        showEdit: (valueOrDefault<bool>(
                                                    currentUserDocument
                                                        ?.isInterestPass,
                                                    false) ==
                                                true) ||
                                            ((valueOrDefault(
                                                            currentUserDocument
                                                                ?.interest1,
                                                            '') !=
                                                        null &&
                                                    valueOrDefault(
                                                            currentUserDocument
                                                                ?.interest1,
                                                            '') !=
                                                        '') &&
                                                (valueOrDefault(
                                                        currentUserDocument
                                                            ?.interest1,
                                                        '') !=
                                                    '')),
                                        editAction: () async {
                                          logFirebaseEvent(
                                              'PROFILE_EDIT_ProfileSectionHeading_CALLB');
                                          logFirebaseEvent(
                                              'ProfileSectionHeading_navigate_to');

                                          context.pushNamed(
                                              ProfileEditletsGoOfflineWidget
                                                  .routeName);
                                        },
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            if (!((valueOrDefault<bool>(
                                        currentUserDocument?.isInterestPass,
                                        false) ==
                                    true) ||
                                ((valueOrDefault(currentUserDocument?.interest1,
                                                '') !=
                                            null &&
                                        valueOrDefault(
                                                currentUserDocument?.interest1,
                                                '') !=
                                            '') &&
                                    (valueOrDefault(
                                            currentUserDocument?.interest1,
                                            '') !=
                                        ''))))
                              AuthUserStreamWidget(
                                builder: (context) => Text(
                                  'let others know what you\'d like to meet up in person to do',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: FlutterFlowTheme.of(context)
                                            .bodyMediumFamily,
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryText,
                                        letterSpacing: 0.0,
                                        useGoogleFonts:
                                            !FlutterFlowTheme.of(context)
                                                .bodyMediumIsCustom,
                                      ),
                                ),
                              ),
                            if ((valueOrDefault<bool>(
                                        currentUserDocument?.isInterestPass,
                                        false) ==
                                    true) ||
                                ((valueOrDefault(currentUserDocument?.interest1,
                                                '') !=
                                            null &&
                                        valueOrDefault(
                                                currentUserDocument?.interest1,
                                                '') !=
                                            '') &&
                                    (valueOrDefault(
                                            currentUserDocument?.interest1,
                                            '') !=
                                        '')))
                              AuthUserStreamWidget(
                                builder: (context) => Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: wrapWithModel(
                                        model: _model.activitycardModel1,
                                        updateCallback: () =>
                                            safeSetState(() {}),
                                        child: ActivitycardWidget(
                                          interst: valueOrDefault(
                                              currentUserDocument?.interest1,
                                              ''),
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: wrapWithModel(
                                        model: _model.activitycardModel2,
                                        updateCallback: () =>
                                            safeSetState(() {}),
                                        child: ActivitycardWidget(
                                          interst: valueOrDefault(
                                              currentUserDocument?.interest2,
                                              ''),
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: wrapWithModel(
                                        model: _model.activitycardModel3,
                                        updateCallback: () =>
                                            safeSetState(() {}),
                                        child: ActivitycardWidget(
                                          interst: valueOrDefault(
                                              currentUserDocument?.interest3,
                                              ''),
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: wrapWithModel(
                                        model: _model.activitycardModel4,
                                        updateCallback: () =>
                                            safeSetState(() {}),
                                        child: ActivitycardWidget(
                                          interst: valueOrDefault(
                                              currentUserDocument?.interest4,
                                              ''),
                                        ),
                                      ),
                                    ),
                                  ].divide(SizedBox(width: 10.0)),
                                ),
                              ),
                            if (!((valueOrDefault<bool>(
                                        currentUserDocument?.isInterestPass,
                                        false) ==
                                    true) ||
                                ((valueOrDefault(currentUserDocument?.interest1,
                                                '') !=
                                            null &&
                                        valueOrDefault(
                                                currentUserDocument?.interest1,
                                                '') !=
                                            '') &&
                                    (valueOrDefault(
                                            currentUserDocument?.interest1,
                                            '') !=
                                        ''))))
                              AuthUserStreamWidget(
                                builder: (context) => FFButtonWidget(
                                  onPressed: () async {
                                    logFirebaseEvent(
                                        'PROFILE_EDIT_CHOOSE_YOUR_ACTIVITIES_BTN_');
                                    logFirebaseEvent('Button_navigate_to');

                                    context.pushNamed(
                                        ProfileEditletsGoOfflineWidget
                                            .routeName);
                                  },
                                  text: 'choose your activities',
                                  options: FFButtonOptions(
                                    width: double.infinity,
                                    height: 45.0,
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 0.0),
                                    iconPadding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 0.0),
                                    color: FlutterFlowTheme.of(context).primary,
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
                                  ),
                                ),
                              ),
                          ].divide(SizedBox(height: 10.0)),
                        ),
                      ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 30.0, 0.0, 0.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Text(
                                  'more about me',
                                  style: FlutterFlowTheme.of(context)
                                      .titleLarge
                                      .override(
                                        fontFamily: FlutterFlowTheme.of(context)
                                            .titleLargeFamily,
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w600,
                                        useGoogleFonts:
                                            !FlutterFlowTheme.of(context)
                                                .titleLargeIsCustom,
                                      ),
                                ),
                                Expanded(
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        6.0, 0.0, 0.0, 0.0),
                                    child: Text(
                                      'optional ',
                                      textAlign: TextAlign.start,
                                      style: FlutterFlowTheme.of(context)
                                          .titleLarge
                                          .override(
                                            fontFamily:
                                                FlutterFlowTheme.of(context)
                                                    .titleLargeFamily,
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryText,
                                            fontSize: 16.0,
                                            letterSpacing: 0.0,
                                            useGoogleFonts:
                                                !FlutterFlowTheme.of(context)
                                                    .titleLargeIsCustom,
                                          ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      AuthUserStreamWidget(
                        builder: (context) => Container(
                          width: double.infinity,
                          child: TextFormField(
                            controller: _model.bioTextController,
                            focusNode: _model.bioFocusNode,
                            onChanged: (_) => EasyDebounce.debounce(
                              '_model.bioTextController',
                              Duration(milliseconds: 2000),
                              () async {
                                logFirebaseEvent(
                                    'PROFILE_EDIT_bio_ON_TEXTFIELD_CHANGE');
                                logFirebaseEvent('bio_backend_call');

                                await currentUserReference!
                                    .update(createUserRecordData(
                                  bio: _model.bioTextController.text,
                                ));
                              },
                            ),
                            autofocus: false,
                            obscureText: false,
                            decoration: InputDecoration(
                              isDense: true,
                              labelStyle: FlutterFlowTheme.of(context)
                                  .labelMedium
                                  .override(
                                    fontFamily: FlutterFlowTheme.of(context)
                                        .labelMediumFamily,
                                    letterSpacing: 0.0,
                                    useGoogleFonts:
                                        !FlutterFlowTheme.of(context)
                                            .labelMediumIsCustom,
                                  ),
                              hintText: 'not compulsory but a nice touch',
                              hintStyle: FlutterFlowTheme.of(context)
                                  .labelMedium
                                  .override(
                                    fontFamily: FlutterFlowTheme.of(context)
                                        .labelMediumFamily,
                                    letterSpacing: 0.0,
                                    useGoogleFonts:
                                        !FlutterFlowTheme.of(context)
                                            .labelMediumIsCustom,
                                  ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: FlutterFlowTheme.of(context).alternate,
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(40.0),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: FlutterFlowTheme.of(context).primary,
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(40.0),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: FlutterFlowTheme.of(context).error,
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(40.0),
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: FlutterFlowTheme.of(context).error,
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(40.0),
                              ),
                              filled: true,
                              fillColor: FlutterFlowTheme.of(context)
                                  .secondaryBackground,
                            ),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: FlutterFlowTheme.of(context)
                                      .bodyMediumFamily,
                                  letterSpacing: 0.0,
                                  useGoogleFonts: !FlutterFlowTheme.of(context)
                                      .bodyMediumIsCustom,
                                ),
                            maxLines: 5,
                            minLines: 5,
                            maxLength: 150,
                            maxLengthEnforcement: MaxLengthEnforcement.enforced,
                            cursorColor:
                                FlutterFlowTheme.of(context).primaryText,
                            validator: _model.bioTextControllerValidator
                                .asValidator(context),
                          ),
                        ),
                      ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 30.0, 0.0, 0.0),
                        child: Text(
                          'additional info ',
                          textAlign: TextAlign.start,
                          style: FlutterFlowTheme.of(context)
                              .titleLarge
                              .override(
                                fontFamily: FlutterFlowTheme.of(context)
                                    .titleLargeFamily,
                                color:
                                    FlutterFlowTheme.of(context).secondaryText,
                                fontSize: 20.0,
                                letterSpacing: 0.0,
                                useGoogleFonts: !FlutterFlowTheme.of(context)
                                    .titleLargeIsCustom,
                              ),
                        ),
                      ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 10.0, 0.0, 0.0),
                        child: Container(
                          width: double.infinity,
                          height: 60.0,
                          decoration: BoxDecoration(),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 1.0, 0.0, 0.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    logFirebaseEvent(
                                        'PROFILE_EDIT_PAGE_Text_zpq9d13a_ON_TAP');
                                    logFirebaseEvent('Text_navigate_to');

                                    context.pushNamed(
                                        ProfileEditAdditionalNameWidget
                                            .routeName);
                                  },
                                  child: Text(
                                    'name',
                                    style: FlutterFlowTheme.of(context)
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
                                  ),
                                ),
                                AuthUserStreamWidget(
                                  builder: (context) => InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'PROFILE_EDIT_PAGE_Text_vqiyw9x7_ON_TAP');
                                      logFirebaseEvent('Text_navigate_to');

                                      context.pushNamed(
                                          ProfileEditAdditionalNameWidget
                                              .routeName);
                                    },
                                    child: Text(
                                      currentUserDisplayName,
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMediumFamily,
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryText,
                                            letterSpacing: 0.0,
                                            useGoogleFonts:
                                                !FlutterFlowTheme.of(context)
                                                    .bodyMediumIsCustom,
                                          ),
                                    ),
                                  ),
                                ),
                                Divider(
                                  thickness: 2.0,
                                  color: FlutterFlowTheme.of(context).alternate,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      if (currentUserDocument?.dateOfBirth != null)
                        AuthUserStreamWidget(
                          builder: (context) => Container(
                            width: double.infinity,
                            height: 70.0,
                            decoration: BoxDecoration(),
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'age',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: FlutterFlowTheme.of(context)
                                            .bodyMediumFamily,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w600,
                                        useGoogleFonts:
                                            !FlutterFlowTheme.of(context)
                                                .bodyMediumIsCustom,
                                      ),
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    if (currentUserDocument?.dateOfBirth !=
                                        null)
                                      Text(
                                        valueOrDefault<String>(
                                          functions
                                              .calculateAge(currentUserDocument!
                                                  .dateOfBirth!)
                                              .toString(),
                                          '00',
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMediumFamily,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryText,
                                              letterSpacing: 0.0,
                                              useGoogleFonts:
                                                  !FlutterFlowTheme.of(context)
                                                      .bodyMediumIsCustom,
                                            ),
                                      ),
                                    Text(
                                      'can\'t be changed',
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMediumFamily,
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryText,
                                            fontSize: 10.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                            useGoogleFonts:
                                                !FlutterFlowTheme.of(context)
                                                    .bodyMediumIsCustom,
                                          ),
                                    ),
                                  ],
                                ),
                                Divider(
                                  thickness: 2.0,
                                  color: FlutterFlowTheme.of(context).alternate,
                                ),
                              ],
                            ),
                          ),
                        ),
                      Container(
                        width: double.infinity,
                        height: 70.0,
                        decoration: BoxDecoration(),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                logFirebaseEvent(
                                    'PROFILE_EDIT_PAGE_Row_um9b16tk_ON_TAP');
                                logFirebaseEvent('Row_navigate_to');

                                context.pushNamed(
                                    ProfileEditStarSignWidget.routeName);
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Text(
                                    'star sign',
                                    style: FlutterFlowTheme.of(context)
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
                                  ),
                                ],
                              ),
                            ),
                            InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                logFirebaseEvent(
                                    'PROFILE_EDIT_PAGE_Row_acrmaurn_ON_TAP');
                                logFirebaseEvent('Row_navigate_to');

                                context.pushNamed(
                                    ProfileEditStarSignWidget.routeName);
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  AuthUserStreamWidget(
                                    builder: (context) => Text(
                                      valueOrDefault(
                                          currentUserDocument?.starSign, ''),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMediumFamily,
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryText,
                                            letterSpacing: 0.0,
                                            useGoogleFonts:
                                                !FlutterFlowTheme.of(context)
                                                    .bodyMediumIsCustom,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Divider(
                              thickness: 2.0,
                              color: FlutterFlowTheme.of(context).alternate,
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: double.infinity,
                        height: 70.0,
                        decoration: BoxDecoration(),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                logFirebaseEvent(
                                    'PROFILE_EDIT_PAGE_Row_dry8nqby_ON_TAP');
                                logFirebaseEvent('Row_navigate_to');

                                context.pushNamed(
                                    ProfileEditAdditionalRelationshipWidget
                                        .routeName);
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Text(
                                    'relationship',
                                    style: FlutterFlowTheme.of(context)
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
                                  ),
                                ],
                              ),
                            ),
                            InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                logFirebaseEvent(
                                    'PROFILE_EDIT_PAGE_Row_pi143i11_ON_TAP');
                                logFirebaseEvent('Row_navigate_to');

                                context.pushNamed(
                                    ProfileEditAdditionalRelationshipWidget
                                        .routeName);
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  AuthUserStreamWidget(
                                    builder: (context) => Text(
                                      valueOrDefault(
                                          currentUserDocument
                                              ?.relationshipStatus,
                                          ''),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMediumFamily,
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryText,
                                            letterSpacing: 0.0,
                                            useGoogleFonts:
                                                !FlutterFlowTheme.of(context)
                                                    .bodyMediumIsCustom,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Divider(
                              thickness: 2.0,
                              color: FlutterFlowTheme.of(context).alternate,
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: double.infinity,
                        height: 70.0,
                        decoration: BoxDecoration(),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                logFirebaseEvent(
                                    'PROFILE_EDIT_PAGE_Row_22ozr6sq_ON_TAP');
                                logFirebaseEvent('Row_navigate_to');

                                context.pushNamed(
                                    ProfileEditAdditionalChildrenWidget
                                        .routeName);
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text(
                                    'children',
                                    style: FlutterFlowTheme.of(context)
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
                                  ),
                                ],
                              ),
                            ),
                            InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                logFirebaseEvent(
                                    'PROFILE_EDIT_PAGE_Row_mdc322zv_ON_TAP');
                                logFirebaseEvent('Row_navigate_to');

                                context.pushNamed(
                                    ProfileEditAdditionalChildrenWidget
                                        .routeName);
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  AuthUserStreamWidget(
                                    builder: (context) => Text(
                                      valueOrDefault(
                                          currentUserDocument?.chldren, ''),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMediumFamily,
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryText,
                                            letterSpacing: 0.0,
                                            useGoogleFonts:
                                                !FlutterFlowTheme.of(context)
                                                    .bodyMediumIsCustom,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Divider(
                              thickness: 2.0,
                              color: FlutterFlowTheme.of(context).alternate,
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: double.infinity,
                        height: 70.0,
                        decoration: BoxDecoration(),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                logFirebaseEvent(
                                    'PROFILE_EDIT_PAGE_Row_46hgvdk6_ON_TAP');
                                logFirebaseEvent('Row_navigate_to');

                                context.pushNamed(
                                    ProfileEditAdditionalLocationWidget
                                        .routeName);
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Text(
                                    'location',
                                    style: FlutterFlowTheme.of(context)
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
                                  ),
                                ],
                              ),
                            ),
                            InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                logFirebaseEvent(
                                    'PROFILE_EDIT_PAGE_Row_admo0o91_ON_TAP');
                                logFirebaseEvent('Row_navigate_to');

                                context.pushNamed(
                                    ProfileEditAdditionalLocationWidget
                                        .routeName);
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  AuthUserStreamWidget(
                                    builder: (context) => Text(
                                      valueOrDefault(
                                          currentUserDocument?.subCity, ''),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMediumFamily,
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryText,
                                            letterSpacing: 0.0,
                                            useGoogleFonts:
                                                !FlutterFlowTheme.of(context)
                                                    .bodyMediumIsCustom,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Divider(
                              thickness: 2.0,
                              color: FlutterFlowTheme.of(context).alternate,
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: double.infinity,
                        height: 70.0,
                        decoration: BoxDecoration(),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                logFirebaseEvent(
                                    'PROFILE_EDIT_PAGE_Row_lhzpmktk_ON_TAP');
                                logFirebaseEvent('Row_navigate_to');

                                context.pushNamed(SignUp010Widget.routeName);
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Text(
                                    'personality type',
                                    style: FlutterFlowTheme.of(context)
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
                                  ),
                                ],
                              ),
                            ),
                            InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                logFirebaseEvent(
                                    'PROFILE_EDIT_PAGE_Row_mkodty57_ON_TAP');
                                logFirebaseEvent('Row_navigate_to');

                                context.pushNamed(SignUp010Widget.routeName);
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  AuthUserStreamWidget(
                                    builder: (context) => Text(
                                      valueOrDefault(
                                          currentUserDocument?.personalityType,
                                          ''),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMediumFamily,
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryText,
                                            letterSpacing: 0.0,
                                            useGoogleFonts:
                                                !FlutterFlowTheme.of(context)
                                                    .bodyMediumIsCustom,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Divider(
                              thickness: 2.0,
                              color: FlutterFlowTheme.of(context).alternate,
                            ),
                          ],
                        ),
                      ),
                      if ((valueOrDefault<bool>(
                                  currentUserDocument?.isInterestPass, false) ==
                              true) &&
                          (valueOrDefault<bool>(
                                  currentUserDocument?.isPromptPass, false) ==
                              true))
                        AuthUserStreamWidget(
                          builder: (context) => Container(
                            width: double.infinity,
                            height: 70.0,
                            decoration: BoxDecoration(),
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Builder(
                                  builder: (context) => InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'PROFILE_EDIT_PAGE_Row_epzv2y9o_ON_TAP');
                                      if (valueOrDefault<bool>(
                                          currentUserDocument?.hideProfile,
                                          false)) {
                                        if (_model.hideProfile == true) {
                                          logFirebaseEvent(
                                              'Row_update_page_state');
                                          _model.hideProfile = false;
                                          safeSetState(() {});
                                        } else {
                                          logFirebaseEvent(
                                              'Row_update_page_state');
                                          _model.hideProfile = true;
                                          safeSetState(() {});
                                        }

                                        logFirebaseEvent('Row_backend_call');

                                        await currentUserReference!
                                            .update(createUserRecordData(
                                          hideProfile: _model.hideProfile,
                                        ));
                                      } else {
                                        logFirebaseEvent('Row_alert_dialog');
                                        await showDialog(
                                          context: context,
                                          builder: (dialogContext) {
                                            return Dialog(
                                              elevation: 0,
                                              insetPadding: EdgeInsets.zero,
                                              backgroundColor:
                                                  Colors.transparent,
                                              alignment:
                                                  AlignmentDirectional(0.0, 0.0)
                                                      .resolve(
                                                          Directionality.of(
                                                              context)),
                                              child: GestureDetector(
                                                onTap: () {
                                                  FocusScope.of(dialogContext)
                                                      .unfocus();
                                                  FocusManager
                                                      .instance.primaryFocus
                                                      ?.unfocus();
                                                },
                                                child: HideProfileWidget(
                                                  onTapYes: () async {
                                                    if (_model.hideProfile ==
                                                        true) {
                                                      logFirebaseEvent(
                                                          '_update_page_state');
                                                      _model.hideProfile =
                                                          false;
                                                      safeSetState(() {});
                                                    } else {
                                                      logFirebaseEvent(
                                                          '_update_page_state');
                                                      _model.hideProfile = true;
                                                      safeSetState(() {});
                                                    }

                                                    logFirebaseEvent(
                                                        '_backend_call');

                                                    await currentUserReference!
                                                        .update(
                                                            createUserRecordData(
                                                      hideProfile:
                                                          _model.hideProfile,
                                                      timeCreated:
                                                          getCurrentTimestamp,
                                                    ));
                                                    logFirebaseEvent(
                                                        '_close_dialog_drawer_etc');
                                                    Navigator.pop(context);
                                                  },
                                                  onTapNo: () async {
                                                    logFirebaseEvent(
                                                        '_close_dialog_drawer_etc');
                                                    Navigator.pop(context);
                                                  },
                                                ),
                                              ),
                                            );
                                          },
                                        );
                                      }
                                    },
                                    child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Expanded(
                                          child: Text(
                                            valueOrDefault<String>(
                                              valueOrDefault<bool>(
                                                      currentUserDocument
                                                          ?.hideProfile,
                                                      false)
                                                  ? 'show profile'
                                                  : 'hide profile',
                                              '[hide_profile]',
                                            ),
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMediumFamily,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.w600,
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
                                Divider(
                                  thickness: 2.0,
                                  color: FlutterFlowTheme.of(context).alternate,
                                ),
                              ],
                            ),
                          ),
                        ),
                    ].divide(SizedBox(height: 12.0)),
                  ),
                ),
              ],
            ),
          ).animateOnPageLoad(animationsMap['columnOnPageLoadAnimation']!),
        ),
      ),
    );
  }
}
