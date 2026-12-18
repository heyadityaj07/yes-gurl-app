import '/auth/base_auth_user_provider.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:async';
import 'dart:math';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'onboarding1_widget.dart' show Onboarding1Widget;
import 'package:smooth_page_indicator/smooth_page_indicator.dart'
    as smooth_page_indicator;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class Onboarding1Model extends FlutterFlowModel<Onboarding1Widget> {
  ///  Local state fields for this page.

  int? currentSlide = 0;

  ///  State fields for stateful widgets in this page.

  // State field(s) for onboardingSlides widget.
  PageController? onboardingSlidesController;

  int get onboardingSlidesCurrentIndex => onboardingSlidesController != null &&
          onboardingSlidesController!.hasClients &&
          onboardingSlidesController!.page != null
      ? onboardingSlidesController!.page!.round()
      : 0;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
