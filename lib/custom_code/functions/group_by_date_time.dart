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

List<ChatMessageModelStruct>? groupByDateTime(
    List<ChatMessageRecord>? chatRecord) {
  String dateTimeFormat(String format, DateTime? dateTime, {String? locale}) {
    if (dateTime == null) {
      return '';
    }
    if (format == 'relative') {
      return timeago.format(dateTime, locale: locale, allowFromNow: true);
    }
    return DateFormat(format, locale).format(dateTime);
  }

  var list = chatRecord
      ?.fold({}, (previousValue, element) {
        Map val = previousValue;
        String date = dateTimeFormat('yyyy-MM-dd', element.textTime!);
        if (!val.containsKey(date)) {
          val[date] = [];
        }

        val[date]?.add(element);
        return val;
      })
      .entries
      .map((e) => {e.key: e.value})
      .toList();
  List<ChatMessageModelStruct> messageList = [];
  for (var element in list ?? []) {
    var message = ChatMessageModelStruct(
        dateTime: DateTime.parse(element.entries.toList()[0].key.toString()),
        messageList: []);
    var messageSortList = element.entries.toList()[0].value.toList();
    messageSortList.sort((a, b) => DateTime.parse(a.textTime.toString())
        .compareTo(DateTime.parse(b.textTime.toString())));
    for (var element1 in messageSortList) {
      message.messageList.add(MessageModelStruct(
          chatRef: element1.chatRef,
          chatText: element1.chatText,
          textTime: element1.textTime,
          userRef: element1.userRef,
          eventImage: element1.eventImage,
          eventreference: element1.eventReference != null
              ? element1.eventReference
              : null));
    }

    messageList.add(message);
  }
  return messageList.reversed.toList();
}
