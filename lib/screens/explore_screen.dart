import 'package:flutter/material.dart';

import '../models/quest_model.dart';
import '../widgets/activities/activity_runner.dart';
import '../widgets/screen_scaffold.dart';
import 'quest_flow.dart';

class ExploreScreen extends StatelessWidget {
  final Quest quest;
  const ExploreScreen({super.key, required this.quest});

  @override
  Widget build(BuildContext context) {
    return ScreenScaffold(
      seed: quest.week + 40,
      body: ActivityRunner(
        quest: quest,
        stage: 'explore',
        bannerTitle: 'EXPLORE',
        def: quest.explore,
        onBack: () => QuestFlow.exitToDashboard(context),
        onFinished: () => QuestFlow.go(context, quest, 'simulate'),
      ),
    );
  }
}
