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

String? formatUrl(String input) {
  // if (input.trim().isEmpty) {
  //   return null;
  // }

  // String url = input.trim();

  // // Add https if missing
  // if (!url.startsWith('http://') && !url.startsWith('https://')) {
  //   url = 'https://$url';
  // }

  // try {
  //   final uri = Uri.parse(url);

  //   // Basic validation
  //   if (uri.hasScheme && uri.host.isNotEmpty) {
  //     return uri.toString();
  //   } else {
  //     return null;
  //   }
  // } catch (e) {
  //   return null;
  // }

  if (input.trim().isEmpty) return null;

  String url = input.trim();

  // Remove spaces inside URL
  url = url.replaceAll(' ', '');

  // Add https if missing
  if (!url.startsWith(RegExp(r'https?:\/\/'))) {
    url = 'https://$url';
  }

  final uri = Uri.tryParse(url);

  if (uri == null) return null;

  // Must have a valid host like instagram.com
  if (uri.host.isEmpty || !uri.host.contains('.')) {
    return null;
  }

  return uri.toString();
}
