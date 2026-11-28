// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:cloud_firestore/cloud_firestore.dart';

Future updatenotification(
  DocumentReference currentUserRef,
  DateTime createdTime,
) async {
  // Add your function code here!
  if (currentUserRef == null || createdTime == null) return;

  try {
    // ✅ Step 1: Fetch notifications (same as your queryBuilder)
    final querySnapshot = await FirebaseFirestore.instance
        .collection('notification') // ⚠️ change if your collection name differs
        .where(
          Filter.or(
            Filter('user', isEqualTo: currentUserRef),
            Filter('manage', isEqualTo: 'admin'),
          ),
        )
        .orderBy('sent_at', descending: true)
        .get();

    final docs = querySnapshot.docs;

    // ✅ Step 2: Filter once (avoid repeated .where)
    final filtered = docs.where((doc) {
      final data = doc.data();
      final sentAt = data['sent_at'] as Timestamp?;
      return sentAt != null && sentAt.toDate().isAfter(createdTime);
    }).toList();

    // ✅ Step 3: Process efficiently
    final futures = <Future>[];

    for (final doc in filtered) {
      final data = doc.data();

      if (data['manage'] == 'admin') {
        futures.add(
          doc.reference.update({
            'delete_list': FieldValue.arrayUnion([currentUserRef])
          }),
        );
      } else if (data['user'] == currentUserRef) {
        futures.add(doc.reference.delete());
      }
    }

    // ✅ Step 4: Run in parallel (FAST)
    await Future.wait(futures);
  } catch (e) {
    print('Error deleting notifications: $e');
  }
}
