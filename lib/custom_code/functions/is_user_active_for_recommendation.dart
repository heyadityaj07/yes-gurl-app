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

bool isUserActiveForRecommendation(String lastOpenedDate) {
  try {
    if (lastOpenedDate == null || lastOpenedDate.trim().isEmpty) {
      return false;
    }

    final parsedDate = DateFormat('MMM d, yyyy').parse(lastOpenedDate);

    final now = DateTime.now();

    final diffInDays = now.difference(parsedDate).inDays;

    if (diffInDays <= 3) {
      return true;
    } else if (diffInDays >= 4 && diffInDays <= 7) {
      return true;
    } else {
      return false;
    }
  } catch (e) {
    print('Error parsing date: $e');
    return false;
  }
  // try {
  //   if (lastOpenedDate == null) return false;

  //   DateTime parsedDate;

  //   // Handle Firestore Timestamp type
  //   if (lastOpenedDate is Timestamp) {
  //     parsedDate = lastOpenedDate.toDate();
  //   }
  //   // Handle legacy or string format
  //   else if (lastOpenedDate is String && lastOpenedDate.trim().isNotEmpty) {
  //     parsedDate = DateFormat('MMM d, yyyy').parse(lastOpenedDate);
  //   } else {
  //     return false;
  //   }

  //   final diffInDays = DateTime.now().difference(parsedDate).inDays;

  //   // Active if opened within 7 days
  //   return diffInDays <= 7;
  // } catch (e) {
  //   print('⚠️ Error parsing date: $e');
  //   return false;
  // }
}
