import '/auth/base_auth_user_provider.dart';
import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/chat/block/block_widget.dart';
import '/chat/chat_dropdown/chat_dropdown_widget.dart';
import '/chat/disconnect/disconnect_widget.dart';
import '/chat/message_box/message_box_widget.dart';
import '/chat/pausealert/pausealert_widget.dart';
import '/chat/ready_to_meet/ready_to_meet_widget.dart';
import '/chat/report/report_widget.dart';
import '/chat/suggest/suggest_widget.dart';
import '/chat/we_met/we_met_widget.dart';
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
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'chat_connections_widget.dart' show ChatConnectionsWidget;
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ChatConnectionsModel extends FlutterFlowModel<ChatConnectionsWidget> {
  ///  Local state fields for this page.

  bool isDialogOpen = false;

  int isseenindex = 0;

  String? messageText;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Read Document] action in chatConnections widget.
  ChatRecord? isChatDocument;
  // Stores action output result for [Firestore Query - Query a collection] action in chatConnections widget.
  List<ChatMessageRecord>? messages;
  // Stores action output result for [Alert Dialog - Custom Dialog] action in IconButton widget.
  String? chatOptions;
  List<ChatMessageRecord>? containerPreviousSnapshot;
  // Stores action output result for [Firestore Query - Query a collection] action in Container widget.
  int? chatCount;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [Backend Call - Create Document] action in IconButton widget.
  ChatMessageRecord? sentedmessage;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }

  /// Action blocks.
  Future checkAndShowSuggestDialog(
    BuildContext context, {
    required ChatRecord? chat,
  }) async {
    bool? bothReady;

    if (isDialogOpen ||
        chat!.suggestShownUsers.contains(currentUserReference)) {
      return;
    }
    logFirebaseEvent('checkAndShowSuggestDialog_custom_action');
    bothReady = await actions.areBothUsersReadyToMeet(
      chat?.responseList?.toList(),
      chat?.userA,
      chat?.userB,
    );
    if (bothReady! && !isDialogOpen) {
      logFirebaseEvent('checkAndShowSuggestDialog_update_page_st');
      isDialogOpen = true;
      updatePage(() {});
      logFirebaseEvent('checkAndShowSuggestDialog_backend_call');

      await chat!.reference.update({
        ...mapToFirestore(
          {
            'suggestShownUsers': FieldValue.arrayUnion([currentUserReference]),
          },
        ),
      });
      logFirebaseEvent('checkAndShowSuggestDialog_alert_dialog');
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
                FocusManager.instance.primaryFocus?.unfocus();
              },
              child: SuggestWidget(),
            ),
          );
        },
      );
    }
    logFirebaseEvent('checkAndShowSuggestDialog_update_page_st');
    isDialogOpen = false;
  }
}
