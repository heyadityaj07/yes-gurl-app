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

bool? isValidUrl(String? url) {
  if (url == null) return false;

  final value = url.trim();
  if (value.isEmpty) return false;

  final uri = Uri.tryParse(value);
  if (uri == null) return false;

  // Must have http/https and a non-empty host
  final hasValidScheme =
      uri.scheme.toLowerCase() == 'http' || uri.scheme.toLowerCase() == 'https';

  return hasValidScheme && uri.host.isNotEmpty;
}
