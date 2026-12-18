import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'signup_progress_model.dart';
export 'signup_progress_model.dart';

class SignupProgressWidget extends StatefulWidget {
  const SignupProgressWidget({
    super.key,
    this.currentStep,
    this.totalSteps,
  });

  final int? currentStep;
  final int? totalSteps;

  @override
  State<SignupProgressWidget> createState() => _SignupProgressWidgetState();
}

class _SignupProgressWidgetState extends State<SignupProgressWidget> {
  late SignupProgressModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SignupProgressModel());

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
      padding: EdgeInsetsDirectional.fromSTEB(24.0, 12.0, 24.0, 12.0),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
        crossAxisAlignment: (FFCrossAxisAlignment.center).flutterValue,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Expanded(
            child: LinearPercentIndicator(
              percent: ((valueOrDefault<int>(widget!.currentStep, 0) ?? 0) /
                  (valueOrDefault<int>(widget!.totalSteps, 0) ?? 0))!,
              lineHeight: 6.0,
              animation: false,
              animateFromLastPercent: true,
              progressColor: FlutterFlowTheme.of(context).accent4,
              backgroundColor: FlutterFlowTheme.of(context).tertiary,
              barRadius: Radius.circular(999.0),
              padding: EdgeInsets.zero,
            ),
          ),
          Container(
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(1.0, 0.0, 0.0, 0.0),
              child: Text(
                '${widget!.currentStep?.toString()} of ${widget!.totalSteps?.toString()}',
                style: FlutterFlowTheme.of(context).labelSmall.override(
                      fontFamily: FlutterFlowTheme.of(context).labelSmallFamily,
                      color: FlutterFlowTheme.of(context).primaryText,
                      letterSpacing: 0.0,
                      useGoogleFonts:
                          !FlutterFlowTheme.of(context).labelSmallIsCustom,
                    ),
              ),
            ),
          ),
        ].divide(SizedBox(width: 8.0)),
      ),
    );
  }
}
