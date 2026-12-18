import '../utils/app_constants.dart';

DateTime _parseTime(dynamic v) =>
    DateTime.tryParse(v?.toString() ?? '') ?? DateTime.fromMillisecondsSinceEpoch(0);

List<int> _intList(dynamic v) =>
    (v as List?)?.map((e) => (e as num).toInt()).toList() ?? <int>[];

/// One complete PLAY (weekly challenge) attempt.
class PlayAttempt {
  final DateTime time;
  final List<int> questionNumbers;
  final List<int> answers; // chosen option index, -1 = no answer
  final List<bool> correct;
  final int score;
  final int total;
  final bool passed;

  PlayAttempt({
    required this.time,
    required this.questionNumbers,
    required this.answers,
    required this.correct,
    required this.score,
    required this.total,
    required this.passed,
  });

  double get accuracy => total == 0 ? 0 : score * 100 / total;

  Map<String, dynamic> toJson() => {
        'time': time.toIso8601String(),
        'qn': questionNumbers,
        'ans': answers,
        'ok': correct,
        'score': score,
        'total': total,
        'passed': passed,
      };

  factory PlayAttempt.fromJson(Map<String, dynamic> j) => PlayAttempt(
        time: _parseTime(j['time']),
        questionNumbers: _intList(j['qn']),
        answers: _intList(j['ans']),
        correct: (j['ok'] as List?)?.map((e) => e == true).toList() ?? <bool>[],
        score: (j['score'] as num?)?.toInt() ?? 0,
        total: (j['total'] as num?)?.toInt() ?? 0,
        passed: j['passed'] == true,
      );
}

/// One "Check" press in an EXPLORE or SIMULATE step.
class StepRecord {
  final String stage; // 'explore' | 'simulate'
  final int step;
  final int correct;
  final int total;
  final DateTime time;

  StepRecord({
    required this.stage,
    required this.step,
    required this.correct,
    required this.total,
    required this.time,
  });

  Map<String, dynamic> toJson() => {
        'stage': stage,
        'step': step,
        'correct': correct,
        'total': total,
        'time': time.toIso8601String(),
      };

  factory StepRecord.fromJson(Map<String, dynamic> j) => StepRecord(
        stage: j['stage']?.toString() ?? '',
        step: (j['step'] as num?)?.toInt() ?? 0,
        correct: (j['correct'] as num?)?.toInt() ?? 0,
        total: (j['total'] as num?)?.toInt() ?? 0,
        time: _parseTime(j['time']),
      );
}

/// Free-text answer saved for teacher review.
class WrittenResponse {
  final String prompt;
  final String text;
  final DateTime time;
  WrittenResponse({required this.prompt, required this.text, required this.time});

  Map<String, dynamic> toJson() => {'prompt': prompt, 'text': text, 'time': time.toIso8601String()};

  factory WrittenResponse.fromJson(Map<String, dynamic> j) => WrittenResponse(
        prompt: j['prompt']?.toString() ?? '',
        text: j['text']?.toString() ?? '',
        time: _parseTime(j['time']),
      );
}

class QuestProgress {
  final int week;
  Set<int> openedParagraphs = <int>{}; // paragraphs the learner has opened (not "understood")
  Set<String> vocabViewed = <String>{};
  bool storyDone = false;
  String stage = 'intro'; // intro | story | learn | explore | simulate | play
  List<PlayAttempt> attempts = [];
  List<StepRecord> steps = [];
  Map<String, WrittenResponse> responses = {};
  int xpAwarded = 0;
  bool passed = false;
  DateTime? passedAt;

  QuestProgress(this.week);

  int get bestScore => attempts.isEmpty ? 0 : attempts.map((a) => a.score).reduce((a, b) => a > b ? a : b);

  PlayAttempt? get bestAttempt {
    if (attempts.isEmpty) return null;
    var best = attempts.first;
    for (final a in attempts) {
      if (a.accuracy > best.accuracy) best = a;
    }
    return best;
  }

  double get bestAccuracy => bestAttempt?.accuracy ?? 0;

  /// Accuracy across every answer the learner ever gave on the PLAY items.
  double get overallAccuracy {
    var c = 0, t = 0;
    for (final a in attempts) {
      c += a.score;
      t += a.total;
    }
    return t == 0 ? 0 : c * 100 / t;
  }

  Map<String, dynamic> toJson() => {
        'week': week,
        'opened': openedParagraphs.toList(),
        'vocab': vocabViewed.toList(),
        'storyDone': storyDone,
        'stage': stage,
        'attempts': attempts.map((a) => a.toJson()).toList(),
        'steps': steps.map((s) => s.toJson()).toList(),
        'responses': responses.map((k, v) => MapEntry(k, v.toJson())),
        'xp': xpAwarded,
        'passed': passed,
        'passedAt': passedAt?.toIso8601String(),
      };

  factory QuestProgress.fromJson(Map<String, dynamic> j) {
    final q = QuestProgress((j['week'] as num?)?.toInt() ?? 0);
    q.openedParagraphs = _intList(j['opened']).toSet();
    q.vocabViewed = ((j['vocab'] as List?) ?? []).map((e) => e.toString()).toSet();
    q.storyDone = j['storyDone'] == true;
    q.stage = j['stage']?.toString() ?? 'intro';
    q.attempts = ((j['attempts'] as List?) ?? [])
        .map((e) => PlayAttempt.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();
    q.steps = ((j['steps'] as List?) ?? [])
        .map((e) => StepRecord.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();
    final resp = (j['responses'] as Map?) ?? {};
    q.responses = resp.map((k, v) =>
        MapEntry(k.toString(), WrittenResponse.fromJson(Map<String, dynamic>.from(v as Map))));
    q.xpAwarded = (j['xp'] as num?)?.toInt() ?? 0;
    q.passed = j['passed'] == true;
    q.passedAt = j['passedAt'] == null ? null : _parseTime(j['passedAt']);
    return q;
  }
}

class StudentProgress {
  final String userId;
  final Map<int, QuestProgress> quests = {};

  StudentProgress(this.userId);

  QuestProgress quest(int week) => quests.putIfAbsent(week, () => QuestProgress(week));

  QuestProgress? peek(int week) => quests[week];

  int get totalXp => quests.values.fold(0, (a, q) => a + q.xpAwarded);
  int get completedCount => quests.values.where((q) => q.passed).length;
  int get badgeCount => completedCount;
  bool get allDone => completedCount >= AppConstants.totalQuests;

  /// Week 1 is always open; every other week opens when the previous week's mastery was reached.
  bool isUnlocked(int week) => week <= 1 || (quests[week - 1]?.passed ?? false);

  /// First week that is not yet mastered (the learner's "current" quest).
  int get currentWeek {
    for (var w = 1; w <= AppConstants.totalQuests; w++) {
      if (!(quests[w]?.passed ?? false)) return w;
    }
    return AppConstants.totalQuests;
  }

  int get totalAttempts => quests.values.fold(0, (a, q) => a + q.attempts.length);

  Map<String, dynamic> toJson() => {
        'userId': userId,
        'quests': quests.map((k, v) => MapEntry('$k', v.toJson())),
      };

  factory StudentProgress.fromJson(Map<String, dynamic> j) {
    final p = StudentProgress(j['userId']?.toString() ?? '');
    final qs = (j['quests'] as Map?) ?? {};
    qs.forEach((k, v) {
      final week = int.tryParse(k.toString());
      if (week != null) {
        p.quests[week] = QuestProgress.fromJson(Map<String, dynamic>.from(v as Map));
      }
    });
    return p;
  }
}
