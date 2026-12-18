import 'package:flutter/material.dart';

import '../data/quest_data.dart';
import '../models/quest_model.dart';
import '../providers/app_provider.dart';
import '../services/badge_service.dart';
import '../utils/app_constants.dart';
import '../utils/app_theme.dart';
import '../utils/text_utils.dart';
import '../widgets/adventure_banner.dart';
import '../widgets/custom_button.dart';
import '../widgets/screen_scaffold.dart';
import '../widgets/story_card.dart';
import 'play_screen.dart';
import 'progress_screen.dart';
import 'quest_intro_screen.dart';
import 'quest_flow.dart';
import 'story_reading_screen.dart';

class ResultsScreen extends StatelessWidget {
  final Quest quest;
  final AttemptOutcome outcome;
  const ResultsScreen({super.key, required this.quest, required this.outcome});

  @override
  Widget build(BuildContext context) {
    final o = outcome;
    final badge = BadgeService.forWeek(quest.week);
    final lastQuest = quest.week >= AppConstants.totalQuests;
    return ScreenScaffold(
      seed: quest.week + 70,
      body: Column(
        children: [
          AdventureBanner(title: 'RESULTS', onBack: () => QuestFlow.exitToDashboard(context)),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const Text('🏆', style: TextStyle(fontSize: 84)),
                  ParchmentPanel(
                    child: Column(
                      children: [
                        Text('Your Score', style: AppText.heading(26, color: const Color(0xFF6B1F1F))),
                        Text('${o.score} / ${o.total}', style: AppText.heading(46)),
                        Text(percentText(o.accuracy), style: AppText.heading(26, color: AppColors.purple)),
                        const SizedBox(height: 10),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: o.passed ? AppColors.greenLight : const Color(0xFFFFEBD6),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: o.passed ? AppColors.green : AppColors.orange, width: 2.5),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(o.passed ? Icons.check_circle_rounded : Icons.info_rounded, color: o.passed ? AppColors.green : AppColors.orange, size: 30),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(o.passed ? AppConstants.masteryMessage : AppConstants.retryMessage, style: AppText.body(14, weight: FontWeight.w800)),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(child: _stat('Correct', '${o.score}', AppColors.green)),
                            const SizedBox(width: 8),
                            Expanded(child: _stat('Incorrect', '${o.total - o.score}', AppColors.red)),
                            const SizedBox(width: 8),
                            Expanded(child: _stat('XP Earned', '+${o.xpEarned}', AppColors.yellowDark)),
                          ],
                        ),
                        if (o.xpEarned == 0 && o.score > 0)
                          Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text('XP counts your best attempt only, so retries never give XP twice.', textAlign: TextAlign.center, style: AppText.body(11, color: AppColors.inkSoft)),
                          ),
                        const SizedBox(height: 10),
                        if (o.passed)
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(color: const Color(0xFFFFF4C2), borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.yellowDark, width: 2)),
                            child: Row(
                              children: [
                                Text(badge.emoji, style: const TextStyle(fontSize: 34)),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(o.newlyPassed ? 'Badge Unlocked:' : 'Badge (already earned):', style: AppText.body(12, color: AppColors.inkSoft)),
                                      Text(badge.name, style: AppText.heading(19)),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 6),
                  if (lastQuest && o.passed)
                    ParchmentPanel(
                      child: Text('You finished all eight quests! Open your final summary to see your progress, strengths, and skills to practice.', style: AppText.body(14, weight: FontWeight.w800)),
                    ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 6, 12, 14),
            child: Wrap(
              alignment: WrapAlignment.center,
              spacing: 8,
              runSpacing: 8,
              children: [
                RoundedButton(
                  label: 'Retry',
                  icon: Icons.refresh_rounded,
                  kind: BtnKind.purple,
                  expand: false,
                  fontSize: 15,
                  onPressed: () => Navigator.of(context).pushReplacement(MaterialPageRoute<void>(builder: (_) => PlayScreen(quest: quest))),
                ),
                RoundedButton(
                  label: 'Review Story',
                  icon: Icons.menu_book_rounded,
                  kind: BtnKind.blue,
                  expand: false,
                  fontSize: 15,
                  onPressed: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => StoryReadingScreen(quest: quest, reviewMode: true))),
                ),
                if (o.passed)
                  RoundedButton(
                    label: lastQuest ? 'Final Summary' : 'Next Quest',
                    icon: Icons.arrow_forward_rounded,
                    kind: BtnKind.green,
                    expand: false,
                    fontSize: 15,
                    onPressed: () {
                      final nav = Navigator.of(context);
                      nav.popUntil((r) => r.isFirst);
                      if (lastQuest) {
                        nav.push(MaterialPageRoute<void>(builder: (_) => const ProgressScreen()));
                      } else {
                        nav.push(MaterialPageRoute<void>(builder: (_) => QuestIntroScreen(quest: QuestData.byWeek(quest.week + 1))));
                      }
                    },
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _stat(String label, String value, Color color) => Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: color, width: 2)),
        child: Column(
          children: [
            Text(value, style: AppText.heading(22, color: color)),
            Text(label, style: AppText.body(11, weight: FontWeight.w800)),
          ],
        ),
      );
}
