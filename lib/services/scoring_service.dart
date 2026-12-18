import '../utils/app_constants.dart';

class ScoringService {
  /// Minimum correct answers for 80% mastery: ceil(total * 0.8) using integer math.
  /// 5 items -> 4, 6 items -> 5, 8 items -> 7 (80% of 8 is 6.4, so 7 are needed).
  static int passCount(int total) => (total * AppConstants.masteryPercent + 99) ~/ 100;

  static double accuracy(int correct, int total) => total == 0 ? 0 : correct * 100 / total;

  static bool isMastery(int correct, int total) => total > 0 && correct >= passCount(total);

  static int xpForScore(int correct) => correct * AppConstants.xpPerCorrect;

  /// XP is awarded only for improvement over the best earlier attempt, so retries and
  /// accidental double submissions can never duplicate XP.
  static int xpDelta(int previouslyAwarded, int correct) {
    final now = xpForScore(correct);
    return now > previouslyAwarded ? now - previouslyAwarded : 0;
  }

  /// Sequencing: 1 point per event in its correct slot. [order] holds the item index per slot.
  static int sequenceCorrect(List<int?> order) {
    var c = 0;
    for (var i = 0; i < order.length; i++) {
      if (order[i] == i) c++;
    }
    return c;
  }
}
