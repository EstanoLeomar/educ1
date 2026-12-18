class AppConstants {
  static const appName = 'ReadQuest';
  static const subtitle = 'A Reading Comprehension Adventure for Grade 6';

  /// Mastery target: 80% accuracy (see ScoringService.passCount).
  static const int masteryPercent = 80;

  /// XP awarded for every correct PLAY answer (the best attempt counts, see ScoringService.xpDelta).
  static const int xpPerCorrect = 10;

  /// null = use every item listed in the pedagogical document for that week.
  /// Set to 5 to give a random 5-item challenge (the document says "five-item challenge"
  /// but lists 6-8 sample items per week).
  static const int? challengeItemLimit = null;

  static const int totalQuests = 8;
  static const double maxContentWidth = 520;
  static const double maxWideWidth = 1100;

  static const masteryMessage =
      'Great Job! You have met the weekly mastery target! You can now proceed to the next quest.';
  static const retryMessage =
      'Good try! Review the story and practice again to improve your understanding.';
}
