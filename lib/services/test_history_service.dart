import 'dart:convert';
import 'dart:math';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/riasec_dimension.dart';
import '../models/saved_test_session.dart';
import '../models/secondary_test_result.dart';
import '../models/test_result.dart';

class TestHistoryService {
  TestHistoryService({SharedPreferences? prefs}) : _prefs = prefs;

  static const _storageKey = 'test_history_v1';
  static const _maxSessions = 50;

  SharedPreferences? _prefs;
  final _random = Random();

  Future<SharedPreferences> get _preferences async {
    return _prefs ??= await SharedPreferences.getInstance();
  }

  Future<List<SavedTestSession>> loadAll() async {
    final prefs = await _preferences;
    final raw = prefs.getString(_storageKey);
    if (raw == null || raw.isEmpty) return [];

    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((item) => SavedTestSession.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<String> savePrimary(
    TestResult result, {
    required String languageCode,
  }) async {
    final session = SavedTestSession(
      id: _newSessionId(),
      completedAt: DateTime.now(),
      languageCode: languageCode,
      primary: result,
    );

    final sessions = await loadAll();
    sessions.insert(0, session);
    while (sessions.length > _maxSessions) {
      sessions.removeLast();
    }
    await _persist(sessions);
    return session.id;
  }

  Future<void> attachSecondary(
    String sessionId, {
    required RiasecDimension dominantDimension,
    required SecondaryTestResult result,
  }) async {
    final sessions = await loadAll();
    final index = sessions.indexWhere((session) => session.id == sessionId);
    if (index == -1) return;

    sessions[index] = sessions[index].copyWith(
      secondary: SavedSecondarySnapshot(
        dominantDimension: dominantDimension,
        result: result,
      ),
    );
    await _persist(sessions);
  }

  Future<void> delete(String id) async {
    final sessions = await loadAll();
    sessions.removeWhere((session) => session.id == id);
    await _persist(sessions);
  }

  Future<void> clearAll() async {
    final prefs = await _preferences;
    await prefs.remove(_storageKey);
  }

  String _newSessionId() {
    final stamp = DateTime.now().microsecondsSinceEpoch;
    final suffix = _random.nextInt(0x7fffffff);
    return '$stamp-$suffix';
  }

  Future<void> _persist(List<SavedTestSession> sessions) async {
    final prefs = await _preferences;
    final encoded = jsonEncode(sessions.map((session) => session.toJson()).toList());
    await prefs.setString(_storageKey, encoded);
  }
}
