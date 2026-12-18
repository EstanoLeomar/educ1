import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/progress_model.dart';

/// Persists each learner's progress as JSON in local storage (shared_preferences:
/// SharedPreferences on Android, browser localStorage on Flutter Web).
/// Data stays on the device/browser. For a real class, replace with a server database.
class ProgressService {
  final SharedPreferences prefs;
  ProgressService(this.prefs);

  static String _key(String userId) => 'rq_progress_v1_$userId';

  StudentProgress load(String userId) {
    final raw = prefs.getString(_key(userId));
    if (raw == null) return StudentProgress(userId);
    try {
      return StudentProgress.fromJson(Map<String, dynamic>.from(jsonDecode(raw) as Map));
    } catch (_) {
      return StudentProgress(userId);
    }
  }

  Future<void> save(StudentProgress p) => prefs.setString(_key(p.userId), jsonEncode(p.toJson()));

  Future<void> clear(String userId) => prefs.remove(_key(userId));
}
