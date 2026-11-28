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

List<NotificationRecord>? managenotificationtime(
  List<NotificationRecord>? notificationdata,
  String? choicechip,
) {
  if (notificationdata == null || notificationdata.isEmpty) return [];

  if (choicechip == null || choicechip.isEmpty) return notificationdata;

  final now = DateTime.now();
  final yesterday = now.subtract(const Duration(days: 1));
  final filter = choicechip.toLowerCase();

  bool isSameDate(DateTime d1, DateTime d2) =>
      d1.year == d2.year && d1.month == d2.month && d1.day == d2.day;

  return notificationdata.where((notification) {
    final sentAt = notification.sentAt;

    if (sentAt == null) return false;

    if (notification.forAdmin == true) return false;

    final diff = now.difference(sentAt).inDays;

    switch (filter) {
      case 'today':
        return isSameDate(sentAt, now);

      case 'yesterday':
        return isSameDate(sentAt, yesterday);

      case 'last 7 days':
        return diff > 1 && diff <= 7;
      // Today & yesterday removed

      case 'last 30 days':
        return diff > 7 && diff <= 30;
      // Today, yesterday & 7 days removed

      case 'older':
        return diff > 30;

      default:
        return false;
    }
  }).toList();
}
