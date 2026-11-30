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

bool locationWithin30Miles(
  String? city,
  String? subCity,
  String? candidateSubCity,
) {
  String _norm(String? value) =>
      value == null ? '' : value.trim().toLowerCase();

  const Map<String, List<String>> _kLegacyLists = {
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
      'buckinghamshire',
      'bedfordshire',
      'hertfordshire',
      'northamptonshire',
      'east sussex',
      'kent',
      'west sussex',
      'hampshire',
      'isle of wight',
    ],
    'south west england': [
      'bristol',
      'gloucestershire',
      'somerset',
      'wiltshire',
      'cornwall',
      'devon',
      'somerset',
      'gloucestershire',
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
      'buckinghamshire',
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

  const List<String> _kGreaterLondon = [
    'london',
    'berkshire',
    'buckinghamshire',
    'kent',
    'surrey',
    'essex',
    'hertfordshire',
  ];

  const Map<String, List<String>> _kNewRegionLocalities = {
    // scotland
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
      'perth and kinross'
    ],
    // south wales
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
    // north wales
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
    // west and mid wales
    'pembrokeshire': ['pembrokeshire', 'carmarthenshire'],
    'carmarthenshire': [
      'carmarthenshire',
      'swansea',
      'pembrokeshire',
      'ceredigion',
    ],
    'ceredigion': ['ceredigion', 'carmarthenshire', 'powys'],
    'powys': ['powys', 'herefordshire', 'shropshire', 'ceredigion'],
    // northern ireland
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
  };

  const Map<String, List<String>> _kExistingLocalityAdditions = {
    'bristol': ['cardiff', 'newport'],
    'gloucestershire': ['newport'],
    'somerset': ['cardiff', 'dorset'],
    'wiltshire': ['newport'],
    'herefordshire': ['newport', 'powys'],
    'shropshire': ['wrexham', 'powys', 'flintshire'],
    'cheshire': ['wrexham', 'flintshire'],
    'merseyside': ['wrexham', 'conwy', 'flintshire'],
    'dorset': ['dorset'],
    'kent': ['essex'],
    'norfolk': ['norfolk'],
  };

  final c = _norm(city);
  final me = _norm(subCity);
  final cand = _norm(candidateSubCity);
  if (cand.isEmpty) return false;

  final legacy = _kLegacyLists[c];
  if (legacy != null && legacy.contains(cand)) return true;

  if (c == 'greater london' && _kGreaterLondon.contains(cand)) return true;

  final row = _kNewRegionLocalities[me];
  if (row != null && row.contains(cand)) return true;

  final extra = _kExistingLocalityAdditions[me];
  if (extra != null && extra.contains(cand)) return true;

  return false;
}
