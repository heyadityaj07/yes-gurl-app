import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/chat/meet_again/meet_again_widget.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:math';
import 'dart:ui';
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'we_met_model.dart';
export 'we_met_model.dart';

class WeMetWidget extends StatefulWidget {
  const WeMetWidget({
    super.key,
    required this.chatDoc,
  });

  final ChatRecord? chatDoc;

  @override
  State<WeMetWidget> createState() => _WeMetWidgetState();
}

class _WeMetWidgetState extends State<WeMetWidget>
    with TickerProviderStateMixin {
  late WeMetModel _model;

  final animationsMap = <String, AnimationInfo>{};

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => WeMetModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('WE_MET_COMP_weMet_ON_INIT_STATE');
      logFirebaseEvent('weMet_backend_call');
      _model.userDoc = await UserRecord.getDocumentOnce(
          widget!.chatDoc?.userA == currentUserReference
              ? widget!.chatDoc!.userB!
              : widget!.chatDoc!.userA!);
    });

    animationsMap.addAll({
      'textOnPageLoadAnimation1': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 150.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
      'textOnPageLoadAnimation2': AnimationInfo(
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
      'rowOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 250.0.ms,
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
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 0.0),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).secondaryBackground,
          borderRadius: BorderRadius.circular(40.0),
        ),
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(15.0, 30.0, 15.0, 30.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'have you met?',
                textAlign: TextAlign.center,
                style: FlutterFlowTheme.of(context).displaySmall.override(
                      fontFamily:
                          FlutterFlowTheme.of(context).displaySmallFamily,
                      fontSize: 27.0,
                      letterSpacing: 0.0,
                      useGoogleFonts:
                          !FlutterFlowTheme.of(context).displaySmallIsCustom,
                    ),
              ).animateOnPageLoad(animationsMap['textOnPageLoadAnimation1']!),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 10.0, 0.0, 10.0),
                child: Text(
                  'she won\'t know you have given feedback',
                  textAlign: TextAlign.center,
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        fontFamily:
                            FlutterFlowTheme.of(context).bodyMediumFamily,
                        letterSpacing: 0.0,
                        useGoogleFonts:
                            !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                      ),
                ).animateOnPageLoad(animationsMap['textOnPageLoadAnimation2']!),
              ),
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: FFButtonWidget(
                      onPressed: () async {
                        logFirebaseEvent('WE_MET_COMP_NO_BTN_ON_TAP');
                        logFirebaseEvent('Button_backend_call');

                        await NotificationRecord.collection
                            .doc()
                            .set(createNotificationRecordData(
                              title: 'We met',
                              description:
                                  '${currentUserDisplayName}${' (${currentUserUid})'} not met with ${_model.userDoc?.displayName}${' (${_model.userDoc?.uid})'} through Chat on ${dateTimeFormat("yMMMd", getCurrentTimestamp)}',
                              sentBy: currentUserReference,
                              user: currentUserReference,
                              sentAt: getCurrentTimestamp,
                              notificationType: 'report',
                              forAdmin: true,
                              chat: widget!.chatDoc?.reference,
                            ));
                        logFirebaseEvent('Button_show_snack_bar');
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Thanks for letting us know',
                              style: TextStyle(
                                color: FlutterFlowTheme.of(context).primaryText,
                              ),
                            ),
                            duration: Duration(milliseconds: 4000),
                            backgroundColor:
                                FlutterFlowTheme.of(context).secondary,
                          ),
                        );
                        logFirebaseEvent('Button_close_dialog_drawer_etc');
                        Navigator.pop(context);
                      },
                      text: 'no',
                      options: FFButtonOptions(
                        width: 90.0,
                        height: 40.0,
                        padding: EdgeInsets.all(8.0),
                        iconPadding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        color: FlutterFlowTheme.of(context).secondaryBackground,
                        textStyle: FlutterFlowTheme.of(context)
                            .bodyMedium
                            .override(
                              fontFamily:
                                  FlutterFlowTheme.of(context).bodyMediumFamily,
                              color: FlutterFlowTheme.of(context).primaryText,
                              letterSpacing: 0.0,
                              useGoogleFonts: !FlutterFlowTheme.of(context)
                                  .bodyMediumIsCustom,
                            ),
                        elevation: 0.0,
                        borderSide: BorderSide(
                          color: FlutterFlowTheme.of(context).alternate,
                          width: 1.0,
                        ),
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                    ),
                  ),
                  Expanded(
                    child: FFButtonWidget(
                      onPressed: () async {
                        logFirebaseEvent('WE_MET_COMP_NOT_YET_BTN_ON_TAP');
                        logFirebaseEvent('Button_backend_call');

                        await NotificationRecord.collection
                            .doc()
                            .set(createNotificationRecordData(
                              title: 'We met',
                              description:
                                  '${currentUserDisplayName}${' (${currentUserUid})'} not met yet with ${_model.userDoc?.displayName}${' (${_model.userDoc?.uid})'} through Chat on ${dateTimeFormat("yMMMd", getCurrentTimestamp)}',
                              sentBy: currentUserReference,
                              user: currentUserReference,
                              sentAt: getCurrentTimestamp,
                              notificationType: 'report',
                              forAdmin: true,
                              chat: widget!.chatDoc?.reference,
                            ));
                        logFirebaseEvent('Button_show_snack_bar');
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Thanks for letting us know',
                              style: TextStyle(
                                color: FlutterFlowTheme.of(context).primaryText,
                              ),
                            ),
                            duration: Duration(milliseconds: 4000),
                            backgroundColor:
                                FlutterFlowTheme.of(context).secondary,
                          ),
                        );
                        logFirebaseEvent('Button_close_dialog_drawer_etc');
                        Navigator.pop(context);
                      },
                      text: 'not yet',
                      options: FFButtonOptions(
                        width: 90.0,
                        height: 40.0,
                        padding: EdgeInsets.all(8.0),
                        iconPadding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        color: FlutterFlowTheme.of(context).secondaryBackground,
                        textStyle: FlutterFlowTheme.of(context)
                            .bodyMedium
                            .override(
                              fontFamily:
                                  FlutterFlowTheme.of(context).bodyMediumFamily,
                              color: FlutterFlowTheme.of(context).primaryText,
                              letterSpacing: 0.0,
                              useGoogleFonts: !FlutterFlowTheme.of(context)
                                  .bodyMediumIsCustom,
                            ),
                        elevation: 0.0,
                        borderSide: BorderSide(
                          color: FlutterFlowTheme.of(context).alternate,
                          width: 1.0,
                        ),
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Builder(
                      builder: (context) => FFButtonWidget(
                        onPressed: () async {
                          logFirebaseEvent('WE_MET_COMP_YES_BTN_ON_TAP');
                          logFirebaseEvent('Button_backend_call');

                          await widget!.chatDoc!.reference.update({
                            ...mapToFirestore(
                              {
                                'weMetList': FieldValue.arrayUnion(
                                    [currentUserReference]),
                              },
                            ),
                          });
                          logFirebaseEvent('Button_backend_call');

                          await NotificationRecord.collection
                              .doc()
                              .set(createNotificationRecordData(
                                title: 'We met',
                                description:
                                    '${currentUserDisplayName}${' (${currentUserUid})'} already met with ${_model.userDoc?.displayName}${' (${_model.userDoc?.uid})'} through Chat on ${dateTimeFormat("yMMMd", getCurrentTimestamp)}',
                                sentBy: currentUserReference,
                                user: currentUserReference,
                                sentAt: getCurrentTimestamp,
                                notificationType: 'report',
                                forAdmin: true,
                                chat: widget!.chatDoc?.reference,
                              ));
                          logFirebaseEvent('Button_close_dialog_drawer_etc');
                          Navigator.pop(context);
                          logFirebaseEvent('Button_alert_dialog');
                          await showDialog(
                            context: context,
                            builder: (dialogContext) {
                              return Dialog(
                                elevation: 0,
                                insetPadding: EdgeInsets.zero,
                                backgroundColor: Colors.transparent,
                                alignment: AlignmentDirectional(0.0, 0.0)
                                    .resolve(Directionality.of(context)),
                                child: MeetAgainWidget(
                                  chatDoc: widget!.chatDoc!,
                                ),
                              );
                            },
                          );
                        },
                        text: 'yes',
                        options: FFButtonOptions(
                          width: 90.0,
                          height: 40.0,
                          padding: EdgeInsets.all(8.0),
                          iconPadding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 0.0),
                          color: FlutterFlowTheme.of(context).primary,
                          textStyle: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .override(
                                fontFamily: FlutterFlowTheme.of(context)
                                    .bodyMediumFamily,
                                color: FlutterFlowTheme.of(context).primaryText,
                                letterSpacing: 0.0,
                                useGoogleFonts: !FlutterFlowTheme.of(context)
                                    .bodyMediumIsCustom,
                              ),
                          elevation: 0.0,
                          borderRadius: BorderRadius.circular(20.0),
                        ),
                      ),
                    ),
                  ),
                ].divide(SizedBox(width: 16.0)),
              ).animateOnPageLoad(animationsMap['rowOnPageLoadAnimation']!),
            ].divide(SizedBox(height: 16.0)),
          ),
        ),
      ),
    );
  }
}
