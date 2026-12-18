import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/user_model.dart';
import '../providers/app_provider.dart';
import '../utils/app_theme.dart';
import '../widgets/custom_button.dart';
import '../widgets/screen_scaffold.dart';
import '../widgets/story_card.dart';
import 'student_dashboard.dart';
import 'teacher_dashboard.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  UserRole? role;
  final idCtrl = TextEditingController();
  final pwCtrl = TextEditingController();
  bool hide = true;
  bool busy = false;
  String? error;

  @override
  void dispose() {
    idCtrl.dispose();
    pwCtrl.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (idCtrl.text.trim().isEmpty) {
      setState(() => error = role == UserRole.teacher ? 'Please enter the username.' : 'Please enter your name.');
      return;
    }
    if (pwCtrl.text.isEmpty) {
      setState(() => error = 'Please enter a password.');
      return;
    }
    setState(() {
      busy = true;
      error = null;
    });
    final app = context.read<AppProvider>();
    final err = role == UserRole.teacher
        ? await app.loginTeacher(idCtrl.text.trim(), pwCtrl.text)
        : await app.loginStudent(idCtrl.text, pwCtrl.text);
    if (!mounted) return;
    if (err != null) {
      setState(() {
        error = err;
        busy = false;
      });
      return;
    }
    final teacher = role == UserRole.teacher;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => teacher ? const TeacherDashboard() : const StudentDashboard()),
      (r) => false,
    );
  }

  InputDecoration _dec(String hint, IconData icon, {Widget? suffix}) => InputDecoration(
        hintText: hint,
        prefixIcon: Icon(icon, color: AppColors.purple),
        suffixIcon: suffix,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.woodLight, width: 2),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final teacher = role == UserRole.teacher;
    return ScreenScaffold(
      seed: 2,
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 20),
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 10, 12, 0),
                child: GestureDetector(
                  onTap: () {
                    if (role != null) {
                      setState(() {
                        role = null;
                        error = null;
                        idCtrl.clear();
                        pwCtrl.clear();
                      });
                    } else {
                      Navigator.of(context).pop();
                    }
                  },
                  child: Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: AppColors.yellow,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.woodDark, width: 2.5),
                    ),
                    child: const Icon(Icons.arrow_back_rounded, color: AppColors.woodDark),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),
            ParchmentPanel(
              margin: const EdgeInsets.symmetric(horizontal: 22),
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Text('Welcome to', style: AppText.heading(22)),
                  Text('ReadQuest!', style: AppText.heading(40, color: AppColors.woodDark)),
                  const SizedBox(height: 14),
                  if (role == null) ...[
                    Text('Who is logging in?', style: AppText.body(15, color: AppColors.inkSoft)),
                    const SizedBox(height: 12),
                    RoundedButton(
                      label: 'Student Login',
                      icon: Icons.school_rounded,
                      onPressed: () => setState(() => role = UserRole.student),
                    ),
                    const SizedBox(height: 12),
                    RoundedButton(
                      label: 'Teacher Login',
                      icon: Icons.person_pin_rounded,
                      kind: BtnKind.orange,
                      onPressed: () => setState(() => role = UserRole.teacher),
                    ),
                  ] else ...[
                    Text(teacher ? 'Teacher Login' : 'Student Login', style: AppText.heading(20, color: AppColors.purple)),
                    const SizedBox(height: 10),
                    TextField(
                      controller: idCtrl,
                      textInputAction: TextInputAction.next,
                      textCapitalization: teacher ? TextCapitalization.none : TextCapitalization.words,
                      autocorrect: false,
                      decoration: _dec(teacher ? 'Username' : 'Your name', Icons.person_rounded),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: pwCtrl,
                      obscureText: hide,
                      onSubmitted: (_) => _login(),
                      decoration: _dec(
                        teacher ? 'Password' : 'Create or enter your password',
                        Icons.lock_rounded,
                        suffix: IconButton(
                          icon: Icon(hide ? Icons.visibility_off : Icons.visibility),
                          onPressed: () => setState(() => hide = !hide),
                        ),
                      ),
                    ),
                    if (error != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Text(error!, textAlign: TextAlign.center, style: AppText.body(13, color: AppColors.red, weight: FontWeight.w800)),
                      ),
                    const SizedBox(height: 14),
                    RoundedButton(label: busy ? 'Please wait…' : 'Log In', onPressed: busy ? null : _login),
                    const SizedBox(height: 10),
                    Text(
                      teacher
                          ? 'Teacher / admin access only.'
                          : 'First time? Type your name and make a password with at least one letter and one number (example: juan123). Your account is created when you log in. Next time, use the same name and password.',
                      textAlign: TextAlign.center,
                      style: AppText.body(12, color: AppColors.inkSoft),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
