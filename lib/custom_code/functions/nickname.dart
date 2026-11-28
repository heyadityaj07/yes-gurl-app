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

String nickname(String name) {
  name = name.toLowerCase();

  // Modify the function to return the correct nickname based on the personality type
  if (name == "intj") {
    return "Architect";
  } else if (name == "intp") {
    return "Logician";
  } else if (name == "entj") {
    return "Commander";
  } else if (name == "entp") {
    return "Debater";
  } else if (name == "infj") {
    return "Advocate";
  } else if (name == "infp") {
    return "Mediator";
  } else if (name == "enfj") {
    return "Protagonist";
  } else if (name == "enfp") {
    return "Campaigner";
  } else if (name == "istj") {
    return "Logistician";
  } else if (name == "isfj") {
    return "Defender";
  } else if (name == "estj") {
    return "Executive";
  } else if (name == "esfj") {
    return "Consul";
  } else if (name == "istp") {
    return "Consul";
  } else if (name == "isfp") {
    return "Adventurer";
  } else if (name == "estp") {
    return "Entrepreneur";
  } else if (name == "esfp") {
    return "Entertainer";
  } else {
    return "Unknown Personality Type"; // In case the name doesn't match any of the types
  }
}
