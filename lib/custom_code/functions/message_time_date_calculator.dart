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

String? messageTimeDateCalculator(DateTime? messageTime) {
  if (messageTime == null) return '';
  final now = DateTime.now();
  final difference = now.difference(messageTime);

  if (difference.inHours < 24) {
    // Show time like 3:45 PM
    return DateFormat.jm().format(messageTime);
  } else {
    // Show date like Jun 22, 2025
    return DateFormat('dd/MM/yyyy').format(messageTime);
  }
}
