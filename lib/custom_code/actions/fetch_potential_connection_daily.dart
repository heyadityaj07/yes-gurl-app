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

import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/backend/api_requests/api_calls.dart';

Future fetchPotentialConnectionDaily() async {
  // Add your function code here!
  try {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      return;
    }

    final userDocSnap =
        await FirebaseFirestore.instance.collection('user').doc(user.uid).get();

    if (!userDocSnap.exists) {
      return;
    }

    final data = userDocSnap.data();
    if (data == null) {
      return;
    }

    // Skip if user account is deactivated
    if (data['isDeactivated'] == true) {
      return;
    }

    final updatedTime = data['updated_time'] as String?;
    final todayFormatted = dateTimeFormat("MMM d, yyyy", DateTime.now());

    // Check if potential connections have already been updated today
    if (updatedTime == todayFormatted) {
      print(
          'fetchPotentialConnectionsDaily: Already updated today ($todayFormatted). Skipping call.');
      return;
    }

    print(
        'fetchPotentialConnectionsDaily: Fetching new potential connections for today...');

    // Run the cloud function asynchronously in background so app startup is never blocked
    unawaited(() async {
      try {
        final token = await user.getIdToken();
        if (token == null || token.isEmpty) {
          return;
        }

        final response = await FetchUsersPotentialConnectionsCall.call(
          token: token,
        );

        print('fetchPotentialConnectionsDaily result: ${response.succeeded}');
      } catch (err) {
        print('fetchPotentialConnectionsDaily background error: $err');
      }
    }());
  } catch (e) {
    print('fetchPotentialConnectionsDaily error: $e');
  }
}
