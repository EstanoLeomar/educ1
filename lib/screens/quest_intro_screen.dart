import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/quest_model.dart';
import '../providers/app_provider.dart';
import '../utils/app_theme.dart';
import '../widgets/adventure_banner.dart';
import '../widgets/custom_button.dart';
import '../widgets/quest_art.dart';
import '../widgets/screen_scaffold.dart';
import '../widgets/story_card.dart';
import 'quest_flow.dart';

class QuestIntroScreen extends StatelessWidget {
  final Quest quest;
  const QuestIntroScreen({super.key, required this.quest});

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppProvider>();
    final qp = app.questProgress(quest.week);
    final started = qp != null && qp.stage != 'intro';
    return ScreenScaffold(
      seed: quest.week + 10,
      body: Column(
        children: [
          AdventureBanner(title: 'Week ${quest.week} Quest', onBack: () => Navigator.of(context).pop()),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 12),
              child: Column(
                children: [
                  QuestArt(quest: quest, height: 200),
                  ParchmentPanel(
                    margin: const EdgeInsets.fromLTRB(12, 12, 12, 6),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(child: Text('Quest Introduction', style: AppText.heading(22, color: const Color(0xFF6B1F1F)))),
                        const SizedBox(height: 4),
                        Center(child: Text(quest.storyTitle, textAlign: TextAlign.center, style: AppText.heading(17, color: AppColors.purple))),
                        const SizedBox(height: 8),
                        Text('“${quest.introQuote}”', style: AppText.body(15)),
                        const SizedBox(height: 10),
                        Text('Your mission', style: AppText.heading(16)),
                        Text('Finish READ → LEARN → EXPLORE → SIMULATE → PLAY and reach the mastery target (80%) to unlock the next quest.',
                            style: AppText.body(13, color: AppColors.inkSoft)),
                        const SizedBox(height: 10),
                        Text('Learning objectives', style: AppText.heading(16)),
                        for (final o in quest.objectives)
                          Padding(
                            padding: const EdgeInsets.only(top: 3),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('⭐ ', style: TextStyle(fontSize: 13)),
                                Expanded(child: Text(o, style: AppText.body(13))),
                              ],
                            ),
                          ),
                        if (quest.story.draftNotice != null) ...[
                          const SizedBox(height: 10),
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFEBD6),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: AppColors.orange, width: 2),
                            ),
                            child: Text('Teacher note: this story is a draft written for the prototype. Please review it before class use.',
                                style: AppText.body(12, color: AppColors.orangeDark, weight: FontWeight.w800)),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 14),
            child: Column(
              children: [
                RoundedButton(
                  label: 'Start Reading',
                  icon: Icons.auto_stories_rounded,
                  fontSize: 22,
                  onPressed: () => QuestFlow.go(context, quest, 'story', replace: false),
                ),
                if (started && qp!.stage != 'story') ...[
                  const SizedBox(height: 8),
                  RoundedButton(
                    label: 'Continue where I left off',
                    icon: Icons.fast_forward_rounded,
                    kind: BtnKind.light,
                    fontSize: 15,
                    onPressed: () => QuestFlow.go(context, quest, qp.stage, replace: false),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
