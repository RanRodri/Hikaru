import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../domain/sanctuary_clock.dart';

/// Local open visit and the queue of visits not yet accepted by the backend.
abstract class SanctuaryVisitStore {
  Future<OpenSanctuaryVisit?> readOpen();

  Future<void> writeOpen(OpenSanctuaryVisit? visit);

  Future<List<SanctuaryVisitDraft>> readQueue();

  Future<void> writeQueue(List<SanctuaryVisitDraft> visits);
}

class SharedPreferencesSanctuaryVisitStore implements SanctuaryVisitStore {
  SharedPreferencesSanctuaryVisitStore(this._preferences);

  static const String openKey = 'sanctuary_visit_open';
  static const String queueKey = 'sanctuary_visit_queue';

  final SharedPreferencesAsync _preferences;

  @override
  Future<OpenSanctuaryVisit?> readOpen() async {
    final raw = await _preferences.getString(openKey);
    if (raw == null || raw.isEmpty) return null;
    try {
      return OpenSanctuaryVisit.fromJson(jsonDecode(raw));
    } on FormatException {
      return null;
    }
  }

  @override
  Future<void> writeOpen(OpenSanctuaryVisit? visit) {
    if (visit == null) return _preferences.remove(openKey);
    return _preferences.setString(openKey, jsonEncode(visit.toJson()));
  }

  @override
  Future<List<SanctuaryVisitDraft>> readQueue() async {
    final raw = await _preferences.getString(queueKey);
    if (raw == null || raw.isEmpty) return const [];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return const [];
      return [
        for (final item in decoded)
          if (SanctuaryVisitDraft.fromJson(item) != null)
            SanctuaryVisitDraft.fromJson(item)!,
      ];
    } on FormatException {
      return const [];
    }
  }

  @override
  Future<void> writeQueue(List<SanctuaryVisitDraft> visits) {
    if (visits.isEmpty) return _preferences.remove(queueKey);
    return _preferences.setString(
      queueKey,
      jsonEncode([for (final visit in visits) visit.toJson()]),
    );
  }
}
