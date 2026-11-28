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

int getNotificationCount(
  List<NotificationRecord> notifications,
  DocumentReference? user,
  DateTime? createdTime,
) {
  // if (notifications.isEmpty || user == null || createdTime == null) {
  //   return 0;
  // }

  // return notifications.where((element) {
  //   final sentAt = element.sentAt;
  //   if (sentAt == null) return false;

  //   if (element.forAdmin == true) return false;

  //   final isNew = sentAt.isAfter(createdTime);

  //   final isForUser = (element.user != null &&
  //       element.user!.path == user.path &&
  //       (element.seen ?? false) == false);

  //   final seenList = element.seenList ?? [];
  //   final deleteList = element.deleteList ?? [];
  //   final isAdminUnseen = (element.manage != null &&
  //       element.manage!.toLowerCase() == 'admin' &&
  //       !seenList.contains(user) &&
  //       !deleteList.contains(user));

  //   return isNew && (isForUser || isAdminUnseen);
  // }).length;
  if (notifications.isEmpty || user == null || createdTime == null) {
    return 0;
  }

  return notifications.where((element) {
    final sentAt = element.sentAt;
    if (sentAt == null) return false;

    if (element.forAdmin == true) return false;

    final isNew = sentAt.isAfter(createdTime);

    final isAdmin = element.manage.toLowerCase() == 'admin';
    final isSeen = isAdmin
        ? (element.seenList.contains(user) || element.deleteList.contains(user))
        : element.seen;

    return isNew && !isSeen && (isAdmin || element.user == user);
  }).length;

  // return notifications!.where((element) {
  //   final sentAt = element.sentAt;

  //   if (sentAt == null) return false;

  //   if (element.forAdmin == true) return false;

  //   // Must be after createdTime
  //   final isNew = sentAt.isAfter(createdTime!);

  //   // User-specific notification AND seen == true
  //   final isForUser = (element.user != null &&
  //       element.user!.path == user!.path &&
  //       element.seen == false);

  //   // Admin notification NOT SEEN by this user
  //   final isAdminUnseen = (element.manage != null &&
  //       element.manage!.toLowerCase() == 'admin' &&
  //       !element.seenList.contains(user) &&
  //       !element.deleteList.contains(user));

  //   return isNew && (isForUser || isAdminUnseen);
  // }).length;
}
