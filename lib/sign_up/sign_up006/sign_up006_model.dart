import '/auth/base_auth_user_provider.dart';
import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/signup_progress_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:async';
import 'dart:math';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'sign_up006_widget.dart' show SignUp006Widget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SignUp006Model extends FlutterFlowModel<SignUp006Widget> {
  ///  State fields for stateful widgets in this page.

  // Model for signupProgress.
  late SignupProgressModel signupProgressModel;

  @override
  void initState(BuildContext context) {
    signupProgressModel = createModel(context, () => SignupProgressModel());
  }

  @override
  void dispose() {
    signupProgressModel.dispose();
  }
}
