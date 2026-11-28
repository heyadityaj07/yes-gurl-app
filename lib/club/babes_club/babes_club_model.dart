import '/components/common_appbar_widget.dart';
import '/components/navbar_widget.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:math';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'babes_club_widget.dart' show BabesClubWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class BabesClubModel extends FlutterFlowModel<BabesClubWidget> {
  ///  Local state fields for this page.

  bool hasUnreadMessages = false;

  bool load = true;

  ///  State fields for stateful widgets in this page.

  // Model for navbar component.
  late NavbarModel navbarModel;
  // Model for commonAppbar component.
  late CommonAppbarModel commonAppbarModel;

  @override
  void initState(BuildContext context) {
    navbarModel = createModel(context, () => NavbarModel());
    commonAppbarModel = createModel(context, () => CommonAppbarModel());
  }

  @override
  void dispose() {
    navbarModel.dispose();
    commonAppbarModel.dispose();
  }
}
