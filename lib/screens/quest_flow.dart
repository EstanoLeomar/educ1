import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/quest_model.dart';
import '../providers/app_provider.dart';
import 'explore_screen.dart';
import 'learn_screen.dart';
import 'play_screen.dart';
import 'quest_intro_screen.dart';
import 'simulate_screen.dart';
import 'story_reading_screen.dart';

/// Routes a learner through INTRO → READ → LEARN → EXPLORE → SIMULATE → PLAY → RESULTS.
class QuestFlow {
  static Widget screenFor(Quest q, String stage) {
    switch (stage) {
      case 'story':
        return StoryReadingScreen(quest: q);
      case 'learn':
        return LearnScreen(quest: q);
      case 'explore':
        return ExploreScreen(quest: q);
      case 'simulate':
        return SimulateScreen(quest: q);
      case 'play':
        return PlayScreen(quest: q);
      default:
        return QuestIntroScreen(quest: q);
    }
  }

  /// Moves to [stage] (replacing the current stage screen) and remembers the progress.
  static void go(BuildContext context, Quest q, String stage, {bool replace = true}) {
    context.read<AppProvider>().setStage(q.week, stage);
    final route = MaterialPageRoute<void>(builder: (_) => screenFor(q, stage));
    if (replace) {
      Navigator.of(context).pushReplacement(route);
    } else {
      Navigator.of(context).push(route);
    }
  }

  static void exitToDashboard(BuildContext context) =>
      Navigator.of(context).popUntil((r) => r.isFirst);
}
