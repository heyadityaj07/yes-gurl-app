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
import 'profile_edit_widget.dart' show ProfileEditWidget;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';

class ProfileEditModel extends FlutterFlowModel<ProfileEditWidget> {
  ///  Local state fields for this page.

  bool hideProfile = false;

  ///  State fields for stateful widgets in this page.

  // Model for ProfileSectionHeading.
  late ProfileSectionHeadingModel profileSectionHeadingModel1;
  // Model for PromptAnswerCard.
  late PromptAnswerCardModel promptAnswerCardModel1;
  // Model for PromptAnswerCard.
  late PromptAnswerCardModel promptAnswerCardModel2;
  // Model for PromptAnswerCard.
  late PromptAnswerCardModel promptAnswerCardModel3;
  // Model for ProfileSectionHeading.
  late ProfileSectionHeadingModel profileSectionHeadingModel2;
  // Model for activitycard component.
  late ActivitycardModel activitycardModel1;
  // Model for activitycard component.
  late ActivitycardModel activitycardModel2;
  // Model for activitycard component.
  late ActivitycardModel activitycardModel3;
  // Model for activitycard component.
  late ActivitycardModel activitycardModel4;
  // State field(s) for bio widget.
  FocusNode? bioFocusNode;
  TextEditingController? bioTextController;
  String? Function(BuildContext, String?)? bioTextControllerValidator;

  @override
  void initState(BuildContext context) {
    profileSectionHeadingModel1 =
        createModel(context, () => ProfileSectionHeadingModel());
    promptAnswerCardModel1 =
        createModel(context, () => PromptAnswerCardModel());
    promptAnswerCardModel2 =
        createModel(context, () => PromptAnswerCardModel());
    promptAnswerCardModel3 =
        createModel(context, () => PromptAnswerCardModel());
    profileSectionHeadingModel2 =
        createModel(context, () => ProfileSectionHeadingModel());
    activitycardModel1 = createModel(context, () => ActivitycardModel());
    activitycardModel2 = createModel(context, () => ActivitycardModel());
    activitycardModel3 = createModel(context, () => ActivitycardModel());
    activitycardModel4 = createModel(context, () => ActivitycardModel());
  }

  @override
  void dispose() {
    profileSectionHeadingModel1.dispose();
    promptAnswerCardModel1.dispose();
    promptAnswerCardModel2.dispose();
    promptAnswerCardModel3.dispose();
    profileSectionHeadingModel2.dispose();
    activitycardModel1.dispose();
    activitycardModel2.dispose();
    activitycardModel3.dispose();
    activitycardModel4.dispose();
    bioFocusNode?.dispose();
    bioTextController?.dispose();
  }
}
