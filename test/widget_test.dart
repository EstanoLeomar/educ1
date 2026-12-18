import 'package:flutter_test/flutter_test.dart';
import 'package:readquest/data/assessment_data.dart';
import 'package:readquest/data/quest_data.dart';
import 'package:readquest/services/scoring_service.dart';
import 'package:readquest/utils/text_utils.dart';

void main() {
  test('80% mastery thresholds', () {
    expect(ScoringService.passCount(5), 4);
    expect(ScoringService.passCount(6), 5);
    expect(ScoringService.passCount(8), 7);
    expect(ScoringService.isMastery(7, 8), true);
    expect(ScoringService.isMastery(6, 8), false);
  });

  test('XP is awarded once per improvement', () {
    expect(ScoringService.xpDelta(0, 5), 50);
    expect(ScoringService.xpDelta(50, 5), 0);
    expect(ScoringService.xpDelta(50, 4), 0);
    expect(ScoringService.xpDelta(40, 6), 20);
  });

  test('sequence scoring counts correctly placed events', () {
    expect(ScoringService.sequenceCorrect([0, 1, 2, 3, 4, 5, 6, 7]), 8);
    expect(ScoringService.sequenceCorrect([1, 0, 2, 3, 4, 5, 6, 7]), 6);
  });

  test('eight quests with valid assessment data', () {
    expect(allQuests.length, 8);
    final seen = <int>{};
    for (final q in allQuests) {
      expect(q.questions.length >= 6, true);
      for (final item in q.questions) {
        expect(item.options.length, 4);
        expect(item.answer >= 0 && item.answer < 4, true);
        expect(seen.add(item.number), true);
      }
    }
    expect(seen.length, 60);
  });

  test('sentence splitting keeps the paragraph text intact', () {
    for (final q in allQuests) {
      for (final p in q.story.paragraphs) {
        expect(splitSentences(p).join(), p);
      }
    }
  });
}
