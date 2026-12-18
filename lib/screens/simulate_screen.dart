import 'package:flutter/material.dart';

import '../models/quest_model.dart';
import '../widgets/activities/activity_runner.dart';
import '../widgets/screen_scaffold.dart';
import 'quest_flow.dart';

class SimulateScreen extends StatelessWidget {
  final Quest quest;
  const SimulateScreen({super.key, required this.quest});

  @override
  Widget build(BuildContext context) {
    return ScreenScaffold(
      seed: quest.week + 50,
      body: ActivityRunner(
        quest: quest,
        stage: 'simulate',
        bannerTitle: 'SIMULATE',
        def: quest.simulate,
        onBack: () => QuestFlow.exitToDashboard(context),
        onFinished: () => QuestFlow.go(context, quest, 'play'),
      ),
    );
  }
}
