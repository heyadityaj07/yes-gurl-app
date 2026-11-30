// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import '/flutter_flow/revenue_cat_util.dart' as revenue_cat;

Future<String> getClubPrice() async {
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
