import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import '/flutter_flow/custom_functions.dart';
import '/flutter_flow/lat_lng.dart';
import '/flutter_flow/place.dart';
import '/flutter_flow/uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/auth/firebase_auth/auth_util.dart';

int? additionCopy(
  List<NotificationRecord> notificationdocument,
  List<NotificationRecord>? adminnotification,
  DocumentReference? currentuserreference,
) {
  int value = 0;

  // Count all user notifications
  value += notificationdocument.length;

  // Count admin notifications seen by this user
  for (NotificationRecord element in adminnotification ?? []) {
    if (!element.seenList.contains(currentuserreference)) {
      value += 1;
    }
  }

  return value;
  // if (num1 == null || num2 == null) return null; // Check for null values
  // return num1 + num2;
}
