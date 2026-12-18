// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:ui';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';

class CommunityLockedPreview extends StatefulWidget {
  const CommunityLockedPreview({
    super.key,
    this.width,
    this.height,
    required this.isInviteOnly,
    required this.communityPath,
    required this.hostPath,
  });

  final double? width;
  final double? height;
  final bool isInviteOnly;
  final String communityPath;
  final String hostPath;

  @override
  State<CommunityLockedPreview> createState() => _CommunityLockedPreviewState();
}

class _CommunityLockedPreviewState extends State<CommunityLockedPreview> {
  bool _isRequested = false;

  @override
  void initState() {
    super.initState();
    _checkRequest();
  }

  Future<void> _checkRequest() async {
    final userRef = currentUserReference;
    if (userRef == null) return;
    final result = await FirebaseFirestore.instance
        .doc(widget.communityPath)
        .collection('join_requests')
        .where('user_ref', isEqualTo: userRef)
        .where('status', isEqualTo: 'pending')
        .limit(1)
        .get();
    if (mounted) setState(() => _isRequested = result.docs.isNotEmpty);
  }

  @override
  Widget build(BuildContext context) {
    final IconData icon = widget.isInviteOnly ? Icons.link : Icons.lock_outline;
    final String heading = widget.isInviteOnly
        ? "you've been invited"
        : 'this is a closed community';
    final String body = widget.isInviteOnly
        ? 'join to see the chat and go to meet ups'
        : (_isRequested
            ? "you'll be added to the community once the host approves you"
            : "once the host approves your request, you'll see the chat and can go to meet ups");
    final String buttonText = widget.isInviteOnly
        ? 'join'
        : (_isRequested ? 'requested' : 'request to join');
    final Color buttonColor = _isRequested
        ? FlutterFlowTheme.of(context).alternate
        : FlutterFlowTheme.of(context).primary;

    return SizedBox(
      width: widget.width ?? double.infinity,
      height: widget.height ?? 320.0,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Static placeholder under blur (no real messages/meetups loaded)
          ImageFiltered(
            imageFilter: ImageFilter.blur(sigmaX: 6.0, sigmaY: 6.0),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: List.generate(
                  3,
                  (i) => Container(
                    margin: const EdgeInsets.only(bottom: 12.0),
                    padding: const EdgeInsets.all(14.0),
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).secondaryBackground,
                      borderRadius: BorderRadius.circular(16.0),
                      border: Border.all(
                        color: FlutterFlowTheme.of(context).alternate,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 28.0,
                              height: 28.0,
                              decoration: BoxDecoration(
                                color: FlutterFlowTheme.of(context).alternate,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 10.0),
                            Container(
                              width: 100.0,
                              height: 12.0,
                              color: FlutterFlowTheme.of(context).alternate,
                            ),
                          ],
                        ),
                        const SizedBox(height: 10.0),
                        Container(
                          width: double.infinity,
                          height: 12.0,
                          color: FlutterFlowTheme.of(context).alternate,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Centered join / request card
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Container(
              padding: const EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                color: FlutterFlowTheme.of(context).secondaryBackground,
                borderRadius: BorderRadius.circular(20.0),
                border: Border.all(
                  color: FlutterFlowTheme.of(context).alternate,
                  width: 1.5,
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    icon,
                    size: 32.0,
                    color: FlutterFlowTheme.of(context).primaryText,
                  ),
                  const SizedBox(height: 10.0),
                  Text(
                    heading,
                    textAlign: TextAlign.center,
                    style: FlutterFlowTheme.of(context).titleMedium.override(
                          fontFamily:
                              FlutterFlowTheme.of(context).titleMediumFamily,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.0,
                          useGoogleFonts:
                              !FlutterFlowTheme.of(context).titleMediumIsCustom,
                        ),
                  ),
                  const SizedBox(height: 6.0),
                  Text(
                    body,
                    textAlign: TextAlign.center,
                    style: FlutterFlowTheme.of(context).bodySmall.override(
                          fontFamily:
                              FlutterFlowTheme.of(context).bodySmallFamily,
                          color: FlutterFlowTheme.of(context).secondaryText,
                          letterSpacing: 0.0,
                          useGoogleFonts:
                              !FlutterFlowTheme.of(context).bodySmallIsCustom,
                        ),
                  ),
                  const SizedBox(height: 14.0),
                  SizedBox(
                    width: double.infinity,
                    height: 44.0,
                    child: ElevatedButton(
                      onPressed: _isRequested
                          ? null
                          : () async {
                              await _performAction();
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: buttonColor,
                        disabledBackgroundColor:
                            FlutterFlowTheme.of(context).alternate,
                        elevation: 0.0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(40.0),
                        ),
                      ),
                      child: Text(
                        buttonText,
                        style: FlutterFlowTheme.of(context).titleSmall.override(
                              fontFamily:
                                  FlutterFlowTheme.of(context).titleSmallFamily,
                              color: FlutterFlowTheme.of(context).primaryText,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.0,
                              useGoogleFonts: !FlutterFlowTheme.of(context)
                                  .titleSmallIsCustom,
                            ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _performAction() async {
    final userRef = currentUserReference;
    if (userRef == null) return;
    final communityRef = FirebaseFirestore.instance.doc(widget.communityPath);
    final hostRef = FirebaseFirestore.instance.doc(widget.hostPath);
    if (widget.isInviteOnly) {
      await communityRef.collection('members').add({
        'user_ref': userRef,
        'joined_at': FieldValue.serverTimestamp(),
        'role': 'member',
        'notifications_enabled': true,
      });
      await communityRef.update({
        'members': FieldValue.increment(1),
        'invited_users': FieldValue.arrayRemove([userRef]),
      });
    } else {
      await communityRef.collection('join_requests').add({
        'user_ref': userRef,
        'host_ref': hostRef,
        'created_at': FieldValue.serverTimestamp(),
        'status': 'pending',
      });
      await FirebaseFirestore.instance.collection('notification').add(
            createNotificationRecordData(
              title:
                  '${currentUserDisplayName} sent a request to join a community',
              sentBy: userRef,
              user: hostRef,
              sentAt: getCurrentTimestamp,
              notificationType: 'join request Community',
              seen: false,
              community: communityRef,
              forAdmin: false,
            ),
          );
      if (mounted) setState(() => _isRequested = true);
    }
  }
}
