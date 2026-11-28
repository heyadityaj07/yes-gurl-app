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
import 'package:firebase_storage/firebase_storage.dart';
import '/auth/firebase_auth/auth_util.dart';

Future<bool> deleteCommunity(DocumentReference? community) async {
  // Add your function code here!
  if (community == null) {
    return false;
  }

  try {
    final communitySnap = await community.get();
    if (!communitySnap.exists) {
      return false;
    }

    final data = communitySnap.data() as Map<String, dynamic>? ?? {};
    final name = (data['name'] as String?)?.trim();
    final communityName =
        (name == null || name.isEmpty) ? 'This community' : name;

    // Notify while member docs still exist. Failure here should not block delete.
    try {
      await sendMultipleUserNotifications(
        community,
        'Community deleted',
        '$communityName has been deleted',
      );
    } catch (_) {}

    await _deleteQuery(community.collection('members'));
    await _deleteQuery(community.collection('messages'));
    await _deleteQuery(community.collection('join_requests'));
    // await _deleteQuery(
    //   NotificationRecord.collection.where('community', isEqualTo: community),
    // );

    final imageUrl = data['community_image'];
    if (imageUrl is String &&
        imageUrl.contains('firebasestorage.googleapis.com')) {
      try {
        await FirebaseStorage.instance.refFromURL(imageUrl).delete();
      } catch (_) {}
    }
    final sendnotification = await FirebaseFirestore.instance
        .collection('notification')
        .where('community', isEqualTo: community)
        .get();

    for (final sendnotificationDoc in sendnotification.docs) {
      await sendnotificationDoc.reference.delete();
    }

    await community.delete();
    return true;
  } catch (_) {
    return false;
  }
}

Future<void> _deleteQuery(Query query) async {
  while (true) {
    final snap = await query.limit(400).get();
    if (snap.docs.isEmpty) {
      return;
    }
    final batch = FirebaseFirestore.instance.batch();
    for (final doc in snap.docs) {
      batch.delete(doc.reference);
    }
    await batch.commit();
    if (snap.docs.length < 400) {
      return;
    }
  }
}

Future sendMultipleUserNotifications(
  DocumentReference communityRef,
  String title,
  String message,
) async {
  // Add your function code here!
  if (title.trim().isEmpty || message.trim().isEmpty) {
    return;
  }

  final members = await queryMembersRecordOnce(parent: communityRef);
  final eligibleUsers = <DocumentReference>[];

  for (final member in members) {
    if (!member.notificationsEnabled) {
      continue;
    }
    final userRef = member.userRef;
    if (userRef == null || userRef.id == currentUserUid) {
      continue;
    }

    final userSnap = await userRef.get();
    if (!userSnap.exists) {
      continue;
    }
    final user = UserRecord.fromSnapshot(userSnap);
    if (!user.isNotificationEnabled) {
      continue;
    }
    eligibleUsers.add(userRef);
  }

  if (eligibleUsers.isEmpty) {
    return;
  }

  // triggerPushNotification(
  //   notificationTitle: title,
  //   notificationText: message,
  //   notificationSound: 'default',
  //   userRefs: eligibleUsers,
  //   initialPageName: 'communityDetail',
  //   parameterData: {
  //     'communityRef': communityRef,
  //   },
  // );

  // Send push notification to all eligible members by adding to ff_user_push_notifications
  await FirebaseFirestore.instance
      .collection('ff_user_push_notifications')
      .doc()
      .set({
    'notification_title': title,
    'notification_text': message,
    'notification_sound': 'default',
    'user_refs': eligibleUsers.map((u) => u.path).join(','),
    'initial_page_name': 'communities', // Safely opens the communities list
    'parameter_data': '{}', // Serialized string so it doesn't crash
    'sender': currentUserReference,
    'timestamp': DateTime.now(),
  });
  const batchSize = 400;
  for (var i = 0; i < eligibleUsers.length; i += batchSize) {
    final chunk = eligibleUsers.skip(i).take(batchSize);
    final batch = FirebaseFirestore.instance.batch();
    for (final userRef in chunk) {
      batch.set(
        NotificationRecord.collection.doc(),
        createNotificationRecordData(
          title: message,
          sentBy: currentUserReference,
          user: userRef,
          sentAt: getCurrentTimestamp,
          notificationType: 'community',
          seen: false,
          community: communityRef,
          forAdmin: false,
        ),
      );
    }
    await batch.commit();
  }
}
