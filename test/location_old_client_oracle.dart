// Frozen copy of the OLD client-side location filter (before the new regions
// rollout). Used only as a regression oracle in tests.
//
// This mirrors the previous `get_matching_today_user_profiles.dart` logic:
// the preferrred_location branches plus the 9-city FFAppState list switch.
// It deliberately keeps the old raw (non-normalised) comparisons, including
// the 'county Durham' capital-D quirk in the north-east list. Do not "fix"
// anything here; it must stay byte-equivalent in behaviour.

bool oldClientLocationPass(
  String? preferred,
  String? city,
  String? subCity,
  String? candidateSubCity,
  Map<String, List<String>> lists,
) {
  bool locationPass = false;
  if (preferred == 'anywhere in the uk') {
    locationPass = true;
  } else if (preferred == 'only my location') {
    locationPass = subCity == candidateSubCity;
  } else if (preferred == 'locations within a 30 mile radius') {
    if (city == 'london') {
      locationPass = (lists['london'] ?? const <String>[])
          .contains(candidateSubCity);
    } else if (city == 'south east england') {
      locationPass = (lists['south east england'] ?? const <String>[])
          .contains(candidateSubCity);
    } else if (city == 'south west england') {
      locationPass = (lists['south west england'] ?? const <String>[])
          .contains(candidateSubCity);
    } else if (city == 'east of england') {
      locationPass = (lists['east of england'] ?? const <String>[])
          .contains(candidateSubCity);
    } else if (city == 'west midlands') {
      locationPass = (lists['west midlands'] ?? const <String>[])
          .contains(candidateSubCity);
    } else if (city == 'east midlands') {
      locationPass = (lists['east midlands'] ?? const <String>[])
          .contains(candidateSubCity);
    } else if (city == 'north west england') {
      locationPass = (lists['north west england'] ?? const <String>[])
          .contains(candidateSubCity);
    } else if (city == 'yorkshire and the humber') {
      locationPass = (lists['yorkshire and the humber'] ?? const <String>[])
          .contains(candidateSubCity);
    } else if (city == 'north east england') {
      locationPass = (lists['north east england'] ?? const <String>[])
          .contains(candidateSubCity);
    }
  }
  return locationPass;
}
