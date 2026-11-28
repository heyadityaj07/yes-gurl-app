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

Future deletenotification(
  DocumentReference currentUserRef,
  DateTime createdTime,
) async {
  // Add your function code here!
  if (currentUserRef == null || createdTime == null) return;

  try {
    final querySnapshot = await FirebaseFirestore.instance
        .collection('notification')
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

    WriteBatch batch = FirebaseFirestore.instance.batch();
    int batchCount = 0;

    for (final doc in filtered) {
      final data = doc.data();

      if (data['manage'] == 'admin') {
        final deleteList = data['delete_list'];
        bool alreadyInList = false;
        if (deleteList is Iterable) {
          alreadyInList = deleteList.contains(currentUserRef);
        }

        if (!alreadyInList) {
          batch.update(doc.reference, {
            'delete_list': FieldValue.arrayUnion([currentUserRef])
          });
          batchCount++;
        }
      } else if (data['user'] == currentUserRef) {
        batch.delete(doc.reference);
        batchCount++;
      }

      // Firestore batch limit is 500 operations
      if (batchCount >= 450) {
        await batch.commit();
        batch = FirebaseFirestore.instance.batch();
        batchCount = 0;
      }
    }

    if (batchCount > 0) {
      await batch.commit();
    }
  } catch (e) {
    debugPrint('Error deleting notifications: $e');
  }
}
