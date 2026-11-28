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

String getChatTimeText(DateTime date) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final messageDate = DateTime(date.year, date.month, date.day);

  final difference = today.difference(messageDate).inDays;

  if (difference == 0) {
    return 'TODAY';
  } else if (difference == 1) {
    return 'YESTERDAY';
  } else if (difference < 7) {
    return DateFormat('EEEE')
        .format(date)
        .toUpperCase(); // Day name (MONDAY, TUESDAY, etc.)
  } else if (date.year == now.year) {
    return DateFormat('MMMM d').format(date).toUpperCase(); // Month and day
  } else {
    return DateFormat('MMMM d, yyyy').format(date).toUpperCase(); // Full date
  }
}
