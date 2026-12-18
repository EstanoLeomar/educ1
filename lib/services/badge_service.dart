import '../data/quest_data.dart';
import '../models/badge_model.dart';
import '../models/progress_model.dart';

class BadgeService {
  static List<BadgeDef> allBadges() => allQuests
      .map((q) => BadgeDef(
            q.week,
            q.badgeName,
            q.badgeEmoji,
            'Reach the mastery target in Week ${q.week}: ${q.topic}.',
          ))
      .toList();

  static List<BadgeDef> earned(StudentProgress p) =>
      allBadges().where((b) => p.peek(b.week)?.passed ?? false).toList();

  static BadgeDef forWeek(int week) => allBadges().firstWhere((b) => b.week == week);
}
