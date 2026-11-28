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

String? getNickName(String personality) {
  if (personality == "intj") {
    return "architect";
  } else if (personality == "intp") {
    return "logician";
  } else if (personality == "entj") {
    return "commander";
  } else if (personality == "entp") {
    return "debater";
  } else if (personality == "infj") {
    return "advocate";
  } else if (personality == "infp") {
    return "mediator";
  } else if (personality == "enfj") {
    return "protagonist";
  } else if (personality == "enfp") {
    return "campaigner";
  } else if (personality == "istj") {
    return "logistician";
  } else if (personality == "isfj") {
    return "defender";
  } else if (personality == "estj") {
    return "executive";
  } else if (personality == "esfj") {
    return "consul";
  } else if (personality == "istp") {
    return "virtuoso";
  } else if (personality == "isfp") {
    return "adventurer";
  } else if (personality == "estp") {
    return "entrepreneur";
  } else if (personality == "esfp") {
    return "entertainer";
  } else {
    return "Unknown"; // In case an invalid personality type is passed.
  }
}
