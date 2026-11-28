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

bool areBothUsersReadyToMeet(
  List<SelectUserResponseStruct>? responseList,
  DocumentReference? userA,
  DocumentReference? userB,
) {
  if (responseList == null || userA == null || userB == null) {
    return false;
  }
  final bool userAReady = responseList.any(
    (r) => r.userReference == userA && r.responseType == 'Ready to meet',
  );
  final bool userBReady = responseList.any(
    (r) => r.userReference == userB && r.responseType == 'Ready to meet',
  );
  return userAReady && userBReady;
}
