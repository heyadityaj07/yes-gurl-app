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

List<UserRecord>? usercheckversion(
  List<UserRecord>? userlist,
  DocumentReference? userreference,
  List<UserRecord>? todayuserlist,
  List<DocumentReference>? senmessagelist,
  List<String> within30milesLondon,
  List<String> within30milesSouthEastEngland,
  List<String> within30milesSouthWestEngland,
  List<String> within30milesEastofEngland,
  List<String> within30milesWestMidlands,
  List<String> within30milesEastMidlands,
  List<String> within30milesNorthWestEngland,
  List<String> within30milesYorkshireandtheHumber,
  List<String> within30milesNorthEastEngland,
) {
  List<UserRecord> lastuserlist = [];
  List<UserRecord> newUserList = [];

  for (UserRecord element in todayuserlist ?? []) {
    if (!(senmessagelist?.contains(element.reference) ?? false)) {
      newUserList.add(element);
    } else {
      lastuserlist.add(element);
    }
    // if (element.messageSent.isNotEmpty) {
    //   if (!element.messageSent.contains(userreference)) {
    //     newUserList.add(element);
    //   } else {
    //     lastuserlist.add(element);
    //   }
    // } else {
    //   lastuserlist.add(element);
    // }
  }

  // newUserList.addAll(lastuserlist);

  // List<UserRecord> value = [];

  // for (var element in newUserList) {
  //   if (currentUserDocument?.preferrredLocation == 'only my location') {
  //     if (currentUserDocument?.city == element?.subCity) {
  //       value.add(element);
  //     }
  //   }
  // }

  // return newUserList;
  //
  // Merge them: new first, then last
  List<UserRecord> orderedList = [...newUserList, ...lastuserlist];

  if (currentUserDocument?.preferrredLocation == 'anywhere in the uk') {
    return orderedList;
  }

  // Apply location filter if required
  if (currentUserDocument?.preferrredLocation == 'only my location') {
    var value = orderedList
        .where((element) => element.subCity == currentUserDocument?.subCity)
        .toList();
    return value;
  }

  if (currentUserDocument?.preferrredLocation ==
      'locations within a 30 mile radius') {
    String? city = currentUserDocument?.city;

    return orderedList.where((element1) {
      if (city == 'london') {
        return within30milesLondon.contains(element1.subCity);
      } else if (city == 'south east england') {
        return within30milesSouthEastEngland.contains(element1.subCity);
      } else if (city == 'south west england') {
        return within30milesSouthWestEngland.contains(element1.subCity);
      } else if (city == 'east of england') {
        return within30milesEastofEngland.contains(element1.subCity);
      } else if (city == 'west midlands') {
        return within30milesWestMidlands.contains(element1.subCity);
      } else if (city == 'east midlands') {
        return within30milesEastMidlands.contains(element1.subCity);
      } else if (city == 'north west england') {
        return within30milesNorthWestEngland.contains(element1.subCity);
      } else if (city == 'yorkshire and the humber') {
        return within30milesYorkshireandtheHumber.contains(element1.subCity);
      } else if (city == 'north east england') {
        return within30milesNorthEastEngland.contains(element1.subCity);
      }
      return false;
    }).toList();
  }

  return orderedList;
}
