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

bool? usercountfunction(
  UserRecord? userlist,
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
  if ((currentUserDocument?.preferrredLocation == 'anywhere in the uk')) {
    return true;
  } else if (currentUserDocument?.preferrredLocation == 'only my location') {
    if (currentUserDocument?.subCity == userlist?.subCity) {
      return true;
    }
  } else if (currentUserDocument?.preferrredLocation ==
      'locations within a 30 mile radius') {
    if (currentUserDocument?.city == 'london') {
      if (within30milesLondon.contains(userlist?.subCity)) {
        return true;
      }
    } else if (currentUserDocument?.city == 'south east england') {
      if (within30milesSouthEastEngland.contains(userlist?.subCity)) {
        return true;
      }
    } else if (currentUserDocument?.city == 'south west england') {
      if (within30milesSouthWestEngland.contains(userlist?.subCity)) {
        return true;
      }
    } else if (currentUserDocument?.city == 'east of england') {
      if (within30milesEastofEngland.contains(userlist?.subCity)) {
        return true;
      }
    } else if (currentUserDocument?.city == 'west midlands') {
      if (within30milesWestMidlands.contains(userlist?.subCity)) {
        return true;
      }
    } else if (currentUserDocument?.city == 'east midlands') {
      if (within30milesEastMidlands.contains(userlist?.subCity)) {
        return true;
      }
    } else if (currentUserDocument?.city == 'north west england') {
      if (within30milesNorthWestEngland.contains(userlist?.subCity)) {
        return true;
      }
    } else if (currentUserDocument?.city == 'yorkshire and the humber') {
      if (within30milesYorkshireandtheHumber.contains(userlist?.subCity)) {
        return true;
      }
    } else if (currentUserDocument?.city == 'north east england') {
      if (within30milesNorthEastEngland.contains(userlist?.subCity)) {
        return true;
      }
    } else {
      return false;
    }
  }
}
