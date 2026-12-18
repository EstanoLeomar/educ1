import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/user_model.dart';

class AuthResult {
  final AppUser? user;
  final String? error;
  const AuthResult.ok(AppUser u)
      : user = u,
        error = null;
  const AuthResult.fail(String e)
      : user = null,
        error = e;
}

abstract class AuthBackend {
  Future<AuthResult> loginStudent(String name, String password);
  Future<AuthResult> loginTeacher(String username, String password);

  /// Every student who has logged in at least once (sorted by name).
  List<AppUser> get students;
  Future<void> reload();
}

/// Local (on-device) authentication.
///  - Students: NAME + self-chosen password (needs a letter and a number). The account is created
///    the first time a name logs in; later logins must use the same password. Records are saved in
///    SharedPreferences (Android storage / browser localStorage) and survive restarts.
///    Passwords are stored as salted SHA-256 hashes, never as plain text.
///  - Teacher/admin: one fixed login (admin / admin123). No sign-up, no way to change it in the app.
/// For a real school deployment use a server-side backend instead (shared student list across devices).
class LocalAuthBackend implements AuthBackend {
  static const _key = 'rq_students_v1';
  static const teacherUsername = 'admin';
  static const teacherPassword = 'admin123';
  static const _avatars = ['🧒', '🦊', '🐼', '🦁', '🐯', '🐸', '🐬', '🦉'];

  final SharedPreferences prefs;
  List<Map<String, dynamic>> _records = [];

  LocalAuthBackend(this.prefs) {
    _load();
  }

  // ── validation (also used by tests) ──
  static String normalizeName(String s) => s.trim().replaceAll(RegExp(r'\s+'), ' ');

  static String? validateName(String name) {
    final n = normalizeName(name);
    if (n.isEmpty) return 'Please enter your name.';
    if (n.length > 40) return 'Your name is too long (40 letters at most).';
    if (!RegExp(r'\p{L}', unicode: true).hasMatch(n)) return 'Your name must contain letters.';
    if (n.toLowerCase() == teacherUsername) return 'Please type your own name.';
    return null;
  }

  static String? validatePassword(String password) {
    if (password.isEmpty) return 'Please enter a password.';
    final hasLetter = RegExp(r'\p{L}', unicode: true).hasMatch(password);
    final hasDigit = RegExp(r'[0-9]').hasMatch(password);
    if (!hasLetter || !hasDigit) {
      return 'Your password needs at least one letter and one number (example: juan123).';
    }
    return null;
  }

  // ── storage ──
  void _load() {
    final raw = prefs.getString(_key);
    if (raw == null) {
      _records = [];
      return;
    }
    try {
      final list = jsonDecode(raw) as List;
      _records = list.map((e) => Map<String, dynamic>.from(e as Map)).toList();
    } catch (_) {
      _records = [];
    }
  }

  Future<void> _save() => prefs.setString(_key, jsonEncode(_records));

  String _hash(String id, String password) =>
      sha256.convert(utf8.encode('readquest|$id|$password')).toString();

  AppUser _toUser(Map<String, dynamic> r) => AppUser(
        id: r['id'].toString(),
        name: r['name'].toString(),
        role: UserRole.student,
        avatar: r['avatar']?.toString() ?? '🧒',
        lastLogin: DateTime.tryParse(r['last']?.toString() ?? ''),
      );

  String _avatarFor(String id) {
    final sum = id.codeUnits.fold<int>(0, (a, b) => a + b);
    return _avatars[sum % _avatars.length];
  }

  @override
  Future<void> reload() async {
    await prefs.reload();
    _load();
  }

  @override
  List<AppUser> get students {
    final list = _records.map(_toUser).toList();
    list.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    return list;
  }

  @override
  Future<AuthResult> loginStudent(String name, String password) async {
    final nameError = validateName(name);
    if (nameError != null) return AuthResult.fail(nameError);
    final pwError = validatePassword(password);
    if (pwError != null) return AuthResult.fail(pwError);

    await reload(); // pick up accounts saved by another tab/session
    final clean = normalizeName(name);
    final id = clean.toLowerCase();
    final now = DateTime.now().toIso8601String();
    final idx = _records.indexWhere((r) => r['id'] == id);
    Map<String, dynamic> record;
    if (idx < 0) {
      record = {
        'id': id,
        'name': clean,
        'hash': _hash(id, password),
        'avatar': _avatarFor(id),
        'created': now,
        'last': now,
      };
      _records.add(record);
    } else {
      record = _records[idx];
      if (record['hash'] != _hash(id, password)) {
        return const AuthResult.fail('That name already has a different password. Please type the correct password.');
      }
      record['last'] = now;
    }
    await _save();
    return AuthResult.ok(_toUser(record));
  }

  @override
  Future<AuthResult> loginTeacher(String username, String password) async {
    if (username.isEmpty || password.isEmpty) {
      return const AuthResult.fail('Please enter the username and password.');
    }
    if (username == teacherUsername && password == teacherPassword) {
      return const AuthResult.ok(AppUser(
        id: 'admin',
        name: 'Admin',
        role: UserRole.teacher,
        grade: 'Teacher / Admin',
        avatar: '👩‍🏫',
      ));
    }
    return const AuthResult.fail('Teacher username or password is incorrect.');
  }
}
