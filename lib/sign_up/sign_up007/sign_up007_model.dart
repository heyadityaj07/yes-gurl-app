import '/auth/base_auth_user_provider.dart';
import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/firebase_storage/storage.dart';
import '/components/signup_progress_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:async';
import 'dart:math';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/index.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'sign_up007_widget.dart' show SignUp007Widget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SignUp007Model extends FlutterFlowModel<SignUp007Widget> {
  ///  State fields for stateful widgets in this page.

  bool isDataUploading_uploadedDataLocalState = false;
  FFUploadedFile uploadedLocalFile_uploadedDataLocalState =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadedDataLocalState = '';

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
