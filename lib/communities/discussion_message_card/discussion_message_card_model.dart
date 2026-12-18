import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/communities/community_message_option/community_message_option_widget.dart';
import '/communities/messagereport/messagereport_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'discussion_message_card_widget.dart' show DiscussionMessageCardWidget;
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class DiscussionMessageCardModel
    extends FlutterFlowModel<DiscussionMessageCardWidget> {
  ///  Local state fields for this component.

  bool? optionsOpen = false;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Alert Dialog - Custom Dialog] action in IconButton widget.
  String? messageOption;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
