import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/communities/community_message_option/community_message_option_widget.dart';
import '/communities/discussion_message_card/discussion_message_card_widget.dart';
import '/communities/messagereport/messagereport_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/link_up/empty_message/empty_message_widget.dart';
import 'dart:math';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'community_discussions_screen_widget.dart'
    show CommunityDiscussionsScreenWidget;
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:provider/provider.dart';

class CommunityDiscussionsScreenModel
    extends FlutterFlowModel<CommunityDiscussionsScreenWidget> {
  ///  Local state fields for this page.

  bool? sending = false;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Alert Dialog - Custom Dialog] action in IconButton widget.
  String? messageOption;
  // State field(s) for ListView widget.

  PagingController<DocumentSnapshot?, MessagesRecord>? listViewPagingController;
  Query? listViewPagingQuery;
  List<StreamSubscription?> listViewStreamSubscriptions = [];

  // Models for discussionMessageCard.
  late FlutterFlowDynamicModels<DiscussionMessageCardModel>
      discussionMessageCardModels;
  // State field(s) for leaveComponent widget.
  FocusNode? leaveComponentFocusNode;
  TextEditingController? leaveComponentTextController;
  String? Function(BuildContext, String?)?
      leaveComponentTextControllerValidator;

  @override
  void initState(BuildContext context) {
    discussionMessageCardModels =
        FlutterFlowDynamicModels(() => DiscussionMessageCardModel());
  }

  @override
  void dispose() {
    listViewStreamSubscriptions.forEach((s) => s?.cancel());
    listViewPagingController?.dispose();

    discussionMessageCardModels.dispose();
    leaveComponentFocusNode?.dispose();
    leaveComponentTextController?.dispose();
  }

  /// Additional helper methods.
  PagingController<DocumentSnapshot?, MessagesRecord> setListViewController(
    Query query, {
    DocumentReference<Object?>? parent,
  }) {
    listViewPagingController ??= _createListViewController(query, parent);
    if (listViewPagingQuery != query) {
      listViewPagingQuery = query;
      listViewPagingController?.refresh();
    }
    return listViewPagingController!;
  }

  PagingController<DocumentSnapshot?, MessagesRecord> _createListViewController(
    Query query,
    DocumentReference<Object?>? parent,
  ) {
    final controller =
        PagingController<DocumentSnapshot?, MessagesRecord>(firstPageKey: null);
    return controller
      ..addPageRequestListener(
        (nextPageMarker) => queryMessagesRecordPage(
          parent: parent,
          queryBuilder: (_) => listViewPagingQuery ??= query,
          nextPageMarker: nextPageMarker,
          streamSubscriptions: listViewStreamSubscriptions,
          controller: controller,
          pageSize: 20,
          isStream: true,
        ),
      );
  }
}
