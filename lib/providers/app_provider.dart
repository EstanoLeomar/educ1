import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/quest_data.dart';
import '../models/progress_model.dart';
import '../models/question_model.dart';
import '../models/quest_model.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';
import '../services/progress_service.dart';
import '../services/scoring_service.dart';

class AttemptOutcome {
  final int score;
  final int total;
  final double accuracy;
  final int xpEarned;
  final bool passed;
  final bool newlyPassed;
  final List<bool> correct;
  const AttemptOutcome({
    required this.score,
    required this.total,
    required this.accuracy,
    required this.xpEarned,
    required this.passed,
    required this.newlyPassed,
    required this.correct,
  });
}

class AppProvider extends ChangeNotifier {
  final SharedPreferences prefs;
  late final AuthBackend auth = LocalAuthBackend(prefs);
  late final ProgressService _store = ProgressService(prefs);

  AppUser? user;
  StudentProgress? progress; // the signed-in STUDENT's own record only
  Map<String, StudentProgress> classProgress = {}; // filled for TEACHERS only

  AppProvider(this.prefs);

  bool get isStudent => user != null && !user!.isTeacher;
  bool get isTeacher => user != null && user!.isTeacher;

  // ── authentication ──
  Future<String?> loginStudent(String name, String password) async =>
      _finishLogin(await auth.loginStudent(name, password));

  Future<String?> loginTeacher(String username, String password) async =>
      _finishLogin(await auth.loginTeacher(username, password));

  Future<String?> _finishLogin(AuthResult r) async {
    final u = r.user;
    if (u == null) return r.error ?? 'Login failed. Please try again.';
    user = u;
    if (u.isTeacher) {
      progress = null;
      await refreshClass();
    } else {
      progress = _store.load(u.id);
      classProgress = {};
    }
    notifyListeners();
    return null;
  }

  void logout() {
    user = null;
    progress = null;
    classProgress = {};
    notifyListeners();
  }

  // ── teacher: class-level read access (students never get this) ──
  Future<void> refreshClass() async {
    if (!isTeacher) return;
    await auth.reload(); // re-reads the saved student list (new logins appear automatically)
    classProgress = {for (final st in auth.students) st.id: _store.load(st.id)};
    notifyListeners();
  }

  // ── student: own record ──
  QuestProgress? questProgress(int week) => isStudent ? progress!.quest(week) : null;

  Future<void> _save() async {
    if (isStudent && progress != null) await _store.save(progress!);
  }

  void setStage(int week, String stage) {
    if (!isStudent) return;
    final q = progress!.quest(week);
    const order = ['intro', 'story', 'learn', 'explore', 'simulate', 'play'];
    if (order.indexOf(stage) > order.indexOf(q.stage)) q.stage = stage;
    _save();
    notifyListeners();
  }

  void openParagraph(int week, int index) {
    if (!isStudent) return;
    final q = progress!.quest(week);
    if (q.openedParagraphs.add(index)) {
      _save();
      notifyListeners();
    }
  }

  void viewVocab(int week, String word) {
    if (!isStudent) return;
    if (progress!.quest(week).vocabViewed.add(word)) _save();
  }

  void markStoryDone(int week) {
    if (!isStudent) return;
    progress!.quest(week).storyDone = true;
    setStage(week, 'learn');
  }

  void recordStep(int week, String stage, int step, int correct, int total) {
    if (!isStudent) return;
    progress!.quest(week).steps.add(
        StepRecord(stage: stage, step: step, correct: correct, total: total, time: DateTime.now()));
    _save();
  }

  void saveResponse(int week, String key, String prompt, String text) {
    if (!isStudent) return;
    progress!.quest(week).responses[key] =
        WrittenResponse(prompt: prompt, text: text, time: DateTime.now());
    _save();
  }

  /// Scores a finished PLAY attempt, stores it, awards XP only for improvement, and
  /// unlocks the badge/next quest on the first mastery.
  AttemptOutcome submitAttempt(Quest quest, List<Question> items, List<int> answers) {
    final correct = <bool>[];
    for (var i = 0; i < items.length; i++) {
      correct.add(answers[i] == items[i].answer);
    }
    final score = correct.where((c) => c).length;
    final total = items.length;
    final passed = ScoringService.isMastery(score, total);
    final outcome = AttemptOutcome(
      score: score,
      total: total,
      accuracy: ScoringService.accuracy(score, total),
      xpEarned: 0,
      passed: passed,
      newlyPassed: false,
      correct: correct,
    );
    if (!isStudent) return outcome;

    final q = progress!.quest(quest.week);
    final delta = ScoringService.xpDelta(q.xpAwarded, score);
    q.xpAwarded += delta;
    final newly = passed && !q.passed;
    if (passed) {
      q.passed = true;
      q.passedAt ??= DateTime.now();
    }
    q.attempts.add(PlayAttempt(
      time: DateTime.now(),
      questionNumbers: items.map((e) => e.number).toList(),
      answers: answers,
      correct: correct,
      score: score,
      total: total,
      passed: passed,
    ));
    _save();
    notifyListeners();
    return AttemptOutcome(
      score: score,
      total: total,
      accuracy: outcome.accuracy,
      xpEarned: delta,
      passed: passed,
      newlyPassed: newly,
      correct: correct,
    );
  }

  Future<void> resetMyProgress() async {
    if (!isStudent) return;
    await _store.clear(user!.id);
    progress = StudentProgress(user!.id);
    notifyListeners();
  }

  int get questCount => allQuests.length;
}
