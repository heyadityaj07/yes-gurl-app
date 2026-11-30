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

List<String> ukLocations(
  String? type,
  String? subCity,
  String? region,
) {
  /// All 14 UK regions (9 existing English regions + 5 new regions).
  const List<String> _kAllUkRegions = [
    'greater london',
    'south east england',
    'south west england',
    'east of england',
    'west midlands',
    'east midlands',
    'north west england',
    'yorkshire and the humber',
    'north east england',
    'scotland',
    'south wales',
    'north wales',
    'west and mid wales',
    'northern ireland',
  ];

  /// Mapping of every UK region (including legacy 'london') to its sub-cities / counties.
  const Map<String, List<String>> _kRegionToSubCities = {
    'greater london': ['london'],
    'london': ['london'],
    'south east england': [
      'berkshire',
      'buckinghamshire',
      'east sussex',
      'hampshire',
      'isle of wight',
      'kent',
      'oxfordshire',
      'surrey',
      'west sussex',
    ],
    'south west england': [
      'bristol',
      'cornwall',
      'devon',
      'dorset',
      'gloucestershire',
      'somerset',
      'wiltshire',
    ],
    'east of england': [
      'bedfordshire',
      'cambridgeshire',
      'essex',
      'hertfordshire',
      'norfolk',
      'suffolk',
    ],
    'west midlands': [
      'herefordshire',
      'shropshire',
      'staffordshire',
      'warwickshire',
      'birmingham',
      'worcestershire',
    ],
    'east midlands': [
      'derbyshire',
      'leicestershire',
      'lincolnshire',
      'northamptonshire',
      'nottinghamshire',
      'rutland',
    ],
    'north west england': [
      'cheshire',
      'cumbria',
      'greater manchester',
      'lancashire',
      'merseyside',
    ],
    'yorkshire and the humber': [
      'east riding of yorkshire',
      'north yorkshire',
      'south yorkshire',
      'west yorkshire',
    ],
    'north east england': [
      'county durham',
      'northumberland',
      'tyne and wear',
    ],
    'scotland': [
      'aberdeen',
      'aberdeenshire',
      'dundee',
      'edinburgh',
      'glasgow',
      'highlands (inverness)',
      'fife',
      'perth and kinross',
      'scottish borders',
      'stirling',
    ],
    'south wales': [
      'cardiff',
      'swansea',
      'newport',
    ],
    'north wales': [
      'wrexham',
      'gwynedd',
      'conwy',
      'flintshire',
    ],
    'west and mid wales': [
      'pembrokeshire',
      'carmarthenshire',
      'ceredigion',
      'powys',
    ],
    'northern ireland': [
      'belfast',
      'county antrim',
      'county down',
      'county armagh',
      'county tyrone',
      'county fermanagh',
      'county londonderry',
    ],
  };

  /// Exact 30-mile radius neighbors per sub-city from the Locations sheet.
  const Map<String, List<String>> _kSubCityWithin30Miles = {
    // Scotland
    'aberdeen': ['aberdeen', 'aberdeenshire'],
    'aberdeenshire': ['aberdeenshire', 'aberdeen'],
    'dundee': ['dundee', 'edinburgh', 'fife', 'perth and kinross'],
    'edinburgh': [
      'edinburgh',
      'dundee',
      'fife',
      'perth and kinross',
      'scottish borders',
      'stirling',
    ],
    'glasgow': ['glasgow', 'stirling'],
    'highlands (inverness)': ['highlands (inverness)'],
    'fife': ['fife', 'dundee', 'edinburgh', 'perth and kinross', 'stirling'],
    'perth and kinross': [
      'perth and kinross',
      'dundee',
      'edinburgh',
      'fife',
      'stirling',
    ],
    'scottish borders': ['scottish borders', 'edinburgh'],
    'stirling': [
      'stirling',
      'edinburgh',
      'glasgow',
      'fife',
      'perth and kinross',
    ],

    // South Wales
    'cardiff': ['cardiff', 'bristol', 'somerset', 'swansea', 'newport'],
    'swansea': ['swansea', 'cardiff', 'carmarthenshire'],
    'newport': [
      'newport',
      'bristol',
      'gloucestershire',
      'wiltshire',
      'herefordshire',
      'cardiff',
    ],

    // North Wales
    'wrexham': [
      'wrexham',
      'shropshire',
      'cheshire',
      'merseyside',
      'conwy',
      'flintshire',
    ],
    'gwynedd': ['gwynedd', 'conwy'],
    'conwy': ['conwy', 'merseyside', 'wrexham', 'gwynedd', 'flintshire'],
    'flintshire': [
      'flintshire',
      'shropshire',
      'cheshire',
      'merseyside',
      'wrexham',
      'conwy',
    ],

    // West and Mid Wales
    'pembrokeshire': ['pembrokeshire', 'carmarthenshire'],
    'carmarthenshire': [
      'carmarthenshire',
      'swansea',
      'pembrokeshire',
      'ceredigion',
    ],
    'ceredigion': ['ceredigion', 'carmarthenshire', 'powys'],
    'powys': ['powys', 'herefordshire', 'shropshire', 'ceredigion'],

    // Northern Ireland
    'belfast': ['belfast', 'county antrim', 'county down', 'county armagh'],
    'county antrim': [
      'county antrim',
      'belfast',
      'county down',
      'county armagh',
      'county londonderry',
    ],
    'county down': ['county down', 'belfast', 'county antrim', 'county armagh'],
    'county armagh': [
      'county armagh',
      'belfast',
      'county antrim',
      'county down',
      'county tyrone',
    ],
    'county tyrone': [
      'county tyrone',
      'county armagh',
      'county fermanagh',
      'county londonderry',
    ],
    'county fermanagh': ['county fermanagh', 'county tyrone'],
    'county londonderry': [
      'county londonderry',
      'county antrim',
      'county tyrone',
    ],

    // Updated English cross-border sub-cities (from Locations sheet)
    'bristol': [
      'bristol',
      'gloucestershire',
      'somerset',
      'wiltshire',
      'cardiff',
      'newport',
    ],
    'gloucestershire': [
      'gloucestershire',
      'bristol',
      'wiltshire',
      'herefordshire',
      'worcestershire',
      'newport',
    ],
    'somerset': ['somerset', 'bristol', 'devon', 'dorset', 'cardiff'],
    'wiltshire': ['wiltshire', 'bristol', 'gloucestershire', 'newport'],
    'herefordshire': [
      'herefordshire',
      'gloucestershire',
      'worcestershire',
      'newport',
      'powys',
    ],
    'shropshire': [
      'shropshire',
      'staffordshire',
      'cheshire',
      'wrexham',
      'powys',
      'flintshire',
    ],
    'cheshire': [
      'cheshire',
      'shropshire',
      'greater manchester',
      'merseyside',
      'wrexham',
      'flintshire',
    ],
    'merseyside': [
      'merseyside',
      'cheshire',
      'greater manchester',
      'lancashire',
      'wrexham',
      'conwy',
      'flintshire',
    ],
  };

  /// Fallback 30-mile lists for existing English regions when subCity isn't overridden above.
  const Map<String, List<String>> _kRegionWithin30MilesFallback = {
    'greater london': [
      'london',
      'berkshire',
      'buckinghamshire',
      'kent',
      'surrey',
      'essex',
      'hertfordshire',
    ],
    'london': [
      'london',
      'berkshire',
      'buckinghamshire',
      'kent',
      'surrey',
      'essex',
      'hertfordshire',
    ],
    'south east england': [
      'berkshire',
      'london',
      'buckinghamshire',
      'hampshire',
      'oxfordshire',
      'surrey',
      'bedfordshire',
      'hertfordshire',
      'northamptonshire',
      'east sussex',
      'kent',
      'west sussex',
      'isle of wight',
    ],
    'south west england': [
      'bristol',
      'gloucestershire',
      'somerset',
      'wiltshire',
      'cornwall',
      'devon',
      'dorset',
      'herefordshire',
      'worcestershire',
    ],
    'east of england': [
      'bedfordshire',
      'buckinghamshire',
      'cambridgeshire',
      'hertfordshire',
      'northamptonshire',
      'rutland',
      'essex',
      'london',
      'kent',
      'suffolk',
    ],
    'west midlands': [
      'herefordshire',
      'gloucestershire',
      'worcestershire',
      'shropshire',
      'staffordshire',
      'cheshire',
      'birmingham',
      'derbyshire',
      'warwickshire',
      'leicestershire',
      'northamptonshire',
    ],
    'east midlands': [
      'derbyshire',
      'staffordshire',
      'birmingham',
      'leicestershire',
      'nottinghamshire',
      'rutland',
      'south yorkshire',
      'warwickshire',
      'northamptonshire',
      'lincolnshire',
      'buckinghamshire',
      'oxfordshire',
      'bedfordshire',
    ],
    'north west england': [
      'cheshire',
      'shropshire',
      'greater manchester',
      'merseyside',
      'cumbria',
      'lancashire',
      'south yorkshire',
      'west yorkshire',
    ],
    'yorkshire and the humber': [
      'east riding of yorkshire',
      'north yorkshire',
      'west yorkshire',
      'county durham',
      'south yorkshire',
      'derbyshire',
      'nottinghamshire',
      'greater manchester',
    ],
    'north east england': [
      'county durham',
      'north yorkshire',
      'northumberland',
      'tyne and wear',
    ],
  };
  final normalizedType = (type ?? '').trim().toLowerCase();
  final normalizedRegion = (region ?? '').trim().toLowerCase();
  final normalizedSubCity = (subCity ?? '').trim().toLowerCase();

  if (normalizedType == 'region' || normalizedType == 'regions') {
    return List<String>.from(_kAllUkRegions);
  }

  if (normalizedType == 'subcity' || normalizedType == 'subcities') {
    return List<String>.from(_kRegionToSubCities[normalizedRegion] ?? const []);
  }

  if (normalizedType == 'within30' || normalizedType == 'within30miles') {
    final bySubCity = _kSubCityWithin30Miles[normalizedSubCity];
    if (bySubCity != null) {
      return List<String>.from(bySubCity);
    }
    return List<String>.from(
        _kRegionWithin30MilesFallback[normalizedRegion] ?? const []);
  }

  return const [];
}
