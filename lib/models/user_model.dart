enum UserRole { student, teacher }

class AppUser {
  /// Students: the lower-cased, space-normalised name (used as the storage key).
  final String id;
  final String name;
  final UserRole role;
  final String grade;
  final String avatar;
  final DateTime? lastLogin;

  const AppUser({
    required this.id,
    required this.name,
    required this.role,
    this.grade = 'Grade 6',
    this.avatar = '🧒',
    this.lastLogin,
  });

  bool get isTeacher => role == UserRole.teacher;
}
