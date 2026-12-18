import 'package:flutter_test/flutter_test.dart';
import 'package:readquest/services/auth_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late SharedPreferences prefs;
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
  });

  test('password needs a letter and a number', () {
    expect(LocalAuthBackend.validatePassword('juan123'), isNull);
    expect(LocalAuthBackend.validatePassword('abc'), isNotNull);
    expect(LocalAuthBackend.validatePassword('12345'), isNotNull);
    expect(LocalAuthBackend.validatePassword(''), isNotNull);
  });

  test('empty names and passwords are rejected', () async {
    final auth = LocalAuthBackend(prefs);
    expect((await auth.loginStudent('', 'juan123')).user, isNull);
    expect((await auth.loginStudent('   ', 'juan123')).user, isNull);
    expect((await auth.loginStudent('Juan Dela Cruz', '')).user, isNull);
    expect((await auth.loginStudent('Juan Dela Cruz', 'nodigits')).user, isNull);
    expect(auth.students, isEmpty);
  });

  test('student account is created, saved, and not duplicated', () async {
    final auth = LocalAuthBackend(prefs);
    final first = await auth.loginStudent('Juan Dela Cruz', 'juan123');
    expect(first.user?.name, 'Juan Dela Cruz');
    final again = await auth.loginStudent('  juan   dela cruz ', 'juan123');
    expect(again.user?.id, first.user?.id);
    expect(auth.students.length, 1);
    final wrong = await auth.loginStudent('Juan Dela Cruz', 'other456');
    expect(wrong.user, isNull);
    await auth.loginStudent('Maria Santos', 'maria1');
    expect(auth.students.map((s) => s.name).toList(), ['Juan Dela Cruz', 'Maria Santos']);
  });

  test('student records persist after the app restarts', () async {
    await LocalAuthBackend(prefs).loginStudent('Ana Reyes', 'ana12345');
    final reopened = LocalAuthBackend(prefs);
    expect(reopened.students.single.name, 'Ana Reyes');
    expect((await reopened.loginStudent('Ana Reyes', 'ana12345')).user, isNotNull);
  });

  test('teacher accepts only admin / admin123', () async {
    final auth = LocalAuthBackend(prefs);
    expect((await auth.loginTeacher('admin', 'admin123')).user?.isTeacher, true);
    expect((await auth.loginTeacher('admin', 'wrong')).user, isNull);
    expect((await auth.loginTeacher('Admin', 'admin123')).user, isNull);
    expect((await auth.loginTeacher('teacher', 'admin123')).user, isNull);
    expect((await auth.loginTeacher('', '')).user, isNull);
  });

  test('a student cannot use the admin name', () async {
    final auth = LocalAuthBackend(prefs);
    expect((await auth.loginStudent('admin', 'admin123')).user, isNull);
  });
}
