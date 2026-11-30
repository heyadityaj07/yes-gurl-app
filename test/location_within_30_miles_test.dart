import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:yes_gurl/custom_code/functions/location_within_30_miles.dart';

import 'location_old_client_oracle.dart';

const String _radius = 'locations within a 30 mile radius';

// Picker universe (same as the backend parity fixture generator).
const Map<String, List<String>> _universe = {
  'greater london': ['london'],
  'london': ['london'],
  'south east england': [
    'berkshire', 'buckinghamshire', 'east sussex', 'hampshire',
    'isle of wight', 'kent', 'oxfordshire', 'surrey', 'west sussex',
  ],
  'south west england': [
    'bristol', 'cornwall', 'devon', 'dorset', 'gloucestershire',
    'somerset', 'wiltshire',
  ],
  'east of england': [
    'bedfordshire', 'cambridgeshire', 'essex', 'hertfordshire', 'norfolk',
    'suffolk',
  ],
  'west midlands': [
    'herefordshire', 'shropshire', 'staffordshire', 'warwickshire',
    'birmingham', 'worcestershire',
  ],
  'east midlands': [
    'derbyshire', 'leicestershire', 'lincolnshire', 'northamptonshire',
    'nottinghamshire', 'rutland',
  ],
  'north west england': [
    'cheshire', 'cumbria', 'greater manchester', 'lancashire', 'merseyside',
  ],
  'yorkshire and the humber': [
    'east riding of yorkshire', 'north yorkshire', 'south yorkshire',
    'west yorkshire',
  ],
  'north east england': ['county durham', 'northumberland', 'tyne and wear'],
  'scotland': [
    'aberdeen', 'aberdeenshire', 'dundee', 'edinburgh', 'glasgow',
    'highlands (inverness)', 'fife', 'perth and kinross', 'scottish borders',
    'stirling',
  ],
  'south wales': ['cardiff', 'swansea', 'newport'],
  'north wales': ['wrexham', 'gwynedd', 'conwy', 'flintshire'],
  'west and mid wales': [
    'pembrokeshire', 'carmarthenshire', 'ceredigion', 'powys',
  ],
  'northern ireland': [
    'belfast', 'county antrim', 'county down', 'county armagh',
    'county tyrone', 'county fermanagh', 'county londonderry',
  ],
};

final List<String> _candidates =
    (_universe.values.expand((value) => value).toSet().toList()..sort());

// The nine FFAppState lists, copied verbatim from lib/app_state.dart,
// including the 'county Durham' capital-D quirk in the north-east list.
const Map<String, List<String>> _oldClientLists = {
  'london': [
    'london', 'berkshire', 'buckinghamshire', 'kent', 'surrey', 'essex',
    'hertfordshire',
  ],
  'south east england': [
    'berkshire', 'london', 'buckinghamshire', 'hampshire', 'oxfordshire',
    'surrey', 'buckinghamshire', 'bedfordshire', 'hertfordshire',
    'northamptonshire', 'east sussex', 'kent', 'west sussex', 'hampshire',
    'isle of wight',
  ],
  'south west england': [
    'bristol', 'gloucestershire', 'somerset', 'wiltshire', 'cornwall',
    'devon', 'somerset', 'gloucestershire', 'herefordshire', 'worcestershire',
  ],
  'east of england': [
    'bedfordshire', 'buckinghamshire', 'cambridgeshire', 'hertfordshire',
    'northamptonshire', 'rutland', 'essex', 'london', 'kent', 'suffolk',
    'buckinghamshire',
  ],
  'west midlands': [
    'herefordshire', 'gloucestershire', 'worcestershire', 'shropshire',
    'staffordshire', 'cheshire', 'birmingham', 'derbyshire', 'warwickshire',
    'leicestershire', 'northamptonshire',
  ],
  'east midlands': [
    'derbyshire', 'staffordshire', 'birmingham', 'leicestershire',
    'nottinghamshire', 'rutland', 'south yorkshire', 'warwickshire',
    'northamptonshire', 'lincolnshire', 'buckinghamshire', 'oxfordshire',
    'bedfordshire',
  ],
  'north west england': [
    'cheshire', 'shropshire', 'greater manchester', 'merseyside', 'cumbria',
    'lancashire', 'south yorkshire', 'west yorkshire',
  ],
  'yorkshire and the humber': [
    'east riding of yorkshire', 'north yorkshire', 'west yorkshire',
    'county durham', 'south yorkshire', 'derbyshire', 'nottinghamshire',
    'greater manchester',
  ],
  'north east england': [
    'county Durham', 'north yorkshire', 'northumberland', 'tyne and wear',
  ],
};

void main() {
  test('1. parity with backend truth table', () {
    final raw = File(
      'test/fixtures/location_truth_table.json',
    ).readAsStringSync();
    final rows = (jsonDecode(raw) as List<dynamic>).cast<Map<String, dynamic>>();

    for (final row in rows) {
      final city = row['city'] as String;
      final subCity = row['sub_city'] as String;
      final accepted =
          (row['accepted'] as List<dynamic>).cast<String>().toSet();
      for (final candidate in _candidates) {
        expect(
          locationWithin30Miles(city, subCity, candidate),
          accepted.contains(candidate),
          reason: 'target=$city/$subCity candidate=$candidate',
        );
      }
    }
  });

  test('2. strict superset of the old client filter', () {
    for (final cityEntry in _universe.entries) {
      for (final subCity in cityEntry.value) {
        for (final candidate in _candidates) {
          final old = oldClientLocationPass(
            _radius,
            cityEntry.key,
            subCity,
            candidate,
            _oldClientLists,
          );
          if (old) {
            expect(
              locationWithin30Miles(cityEntry.key, subCity, candidate),
              true,
              reason: 'old accepted $cityEntry/$subCity -> $candidate',
            );
          }
        }
      }
    }
  });

  test('3. new-region spot checks', () {
    expect(locationWithin30Miles('scotland', 'dundee', 'edinburgh'), true);
    expect(locationWithin30Miles('scotland', 'dundee', 'fife'), true);
    expect(
      locationWithin30Miles('scotland', 'dundee', 'perth and kinross'),
      true,
    );
    expect(locationWithin30Miles('scotland', 'dundee', 'glasgow'), false);

    expect(locationWithin30Miles('south wales', 'cardiff', 'bristol'), true);
    expect(locationWithin30Miles('south wales', 'cardiff', 'newport'), true);
    expect(locationWithin30Miles('south wales', 'cardiff', 'swansea'), true);

    expect(
      locationWithin30Miles('south west england', 'bristol', 'cardiff'),
      true,
    );
    expect(
      locationWithin30Miles('south west england', 'bristol', 'newport'),
      true,
    );

    expect(
      locationWithin30Miles('south west england', 'somerset', 'cardiff'),
      true,
    );
    expect(
      locationWithin30Miles('south west england', 'somerset', 'dorset'),
      true,
    );

    expect(
      locationWithin30Miles('south west england', 'dorset', 'dorset'),
      true,
    );
    expect(
      locationWithin30Miles('south west england', 'dorset', 'somerset'),
      true,
    );
    expect(
      locationWithin30Miles('south east england', 'kent', 'essex'),
      true,
    );
    expect(
      locationWithin30Miles('east of england', 'norfolk', 'norfolk'),
      true,
    );

    expect(
      locationWithin30Miles(
        'scotland',
        'highlands (inverness)',
        'highlands (inverness)',
      ),
      true,
    );
    for (final candidate in _candidates) {
      if (candidate == 'highlands (inverness)') continue;
      expect(
        locationWithin30Miles(
          'scotland',
          'highlands (inverness)',
          candidate,
        ),
        false,
        reason: 'highlands should not accept $candidate',
      );
    }

    expect(locationWithin30Miles('greater london', 'london', 'kent'), true);
    expect(locationWithin30Miles('london', 'london', 'kent'), true);
  });

  test('4. normalisation', () {
    expect(
      locationWithin30Miles(' Scotland ', ' Dundee ', 'EDINBURGH'),
      true,
    );
  });

  test('5. safety: null/empty/garbage never throws and returns false', () {
    expect(locationWithin30Miles(null, null, null), false);
    expect(locationWithin30Miles('', '', ''), false);
    expect(locationWithin30Miles('   ', '   ', '   '), false);
    expect(locationWithin30Miles('garbage', 'garbage', 'garbage'), false);
    expect(locationWithin30Miles(null, null, 'london'), false);
    expect(locationWithin30Miles('london', 'london', null), false);
    expect(locationWithin30Miles('london', 'london', ''), false);
    expect(locationWithin30Miles('scotland', 'dundee', ''), false);
  });
}
