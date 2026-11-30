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
import '/flutter_flow/revenue_cat_util.dart' as revenue_cat;

String getClubPrice() {
  final monthlyPackage = revenue_cat.offerings?.current?.monthly;
  if (monthlyPackage == null) {
    return '£2.99';
  }
  final price = revenue_cat.pricePerMonthString(monthlyPackage);
  if (price == null || price.trim().isEmpty) {
    return '£2.99';
  }
  return price;
}
