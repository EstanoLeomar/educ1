import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/quest_data.dart';
import '../models/progress_model.dart';
import '../providers/app_provider.dart';
import '../utils/app_constants.dart';
import '../utils/app_theme.dart';
import '../utils/text_utils.dart';
import '../widgets/adventure_banner.dart';
import '../widgets/progress_bar.dart';
import '../widgets/screen_scaffold.dart';
import '../widgets/story_card.dart';

String formatDate(DateTime t) {
  String two(int n) => n.toString().padLeft(2, '0');
  return '${t.year}-${two(t.month)}-${two(t.day)} ${two(t.hour)}:${two(t.minute)}';
}

/// Progress tab: achievements, reading progress, accuracy per competency, assessment history.
class ProgressView extends StatelessWidget {
  const ProgressView({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>().progress!;
    final history = <MapEntry<int, PlayAttempt>>[];
    for (final q in p.quests.values) {
      for (final a in q.attempts) {
        history.add(MapEntry(q.week, a));
      }
    }
    history.sort((a, b) => b.value.time.compareTo(a.value.time));
    final needs = [
      for (final q in allQuests)
        if ((p.peek(q.week)?.attempts.isNotEmpty ?? false) && (p.peek(q.week)!.bestAccuracy < AppConstants.masteryPercent)) q
    ];
    return ListView(
      padding: const EdgeInsets.only(bottom: 16),
      children: [
        const AdventureBanner(title: 'My Progress'),
        ParchmentPanel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Achievement Summary', style: AppText.heading(18)),
              const SizedBox(height: 8),
              Row(
                children: [
                  _tile('XP', '${p.totalXp}', AppColors.yellowDark),
                  _tile('Badges', '${p.badgeCount}', AppColors.purple),
                  _tile('Quests', '${p.completedCount}/${AppConstants.totalQuests}', AppColors.green),
                  _tile('Attempts', '${p.totalAttempts}', AppColors.blue),
                ],
              ),
            ],
          ),
        ),
        ParchmentPanel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Reading Progress', style: AppText.heading(18)),
              Text('Paragraphs you have opened (opening a paragraph does not mean you understood it).', style: AppText.body(11, color: AppColors.inkSoft)),
              const SizedBox(height: 6),
              for (final q in allQuests)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 3),
                  child: Row(
                    children: [
                      SizedBox(width: 56, child: Text('Week ${q.week}', style: AppText.body(12, weight: FontWeight.w800))),
                      Expanded(child: AppProgressBar(value: (p.peek(q.week)?.openedParagraphs.length ?? 0) / q.story.paragraphs.length, height: 8)),
                      const SizedBox(width: 6),
                      Text('${p.peek(q.week)?.openedParagraphs.length ?? 0}/${q.story.paragraphs.length}', style: AppText.body(11)),
                    ],
                  ),
                ),
            ],
          ),
        ),
        ParchmentPanel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Accuracy per Competency', style: AppText.heading(18)),
              Text('Best weekly challenge score. Target: ${AppConstants.masteryPercent}%.', style: AppText.body(11, color: AppColors.inkSoft)),
              const SizedBox(height: 6),
              for (final q in allQuests)
                Builder(builder: (ctx) {
                  final qp = p.peek(q.week);
                  final acc = qp?.bestAccuracy ?? 0;
                  final tried = qp != null && qp.attempts.isNotEmpty;
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Week ${q.week} — ${q.topic}', maxLines: 1, overflow: TextOverflow.ellipsis, style: AppText.body(12, weight: FontWeight.w800)),
                        Row(
                          children: [
                            Expanded(child: AppProgressBar(value: acc / 100, height: 9, color: acc >= AppConstants.masteryPercent ? AppColors.green : AppColors.orange)),
                            const SizedBox(width: 6),
                            Text(tried ? percentText(acc) : '—', style: AppText.body(11)),
                          ],
                        ),
                      ],
                    ),
                  );
                }),
            ],
          ),
        ),
        if (needs.isNotEmpty)
          ParchmentPanel(
            color: const Color(0xFFFFEBD6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Skills to Practice', style: AppText.heading(18)),
                for (final q in needs)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text('• Week ${q.week}: ${q.topic}. Reread “${q.storyTitle}” and try the challenge again.', style: AppText.body(13)),
                  ),
              ],
            ),
          ),
        ParchmentPanel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Assessment History', style: AppText.heading(18)),
              if (history.isEmpty) Text('No challenges taken yet.', style: AppText.body(13, color: AppColors.inkSoft)),
              for (final h in history.take(30))
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 3),
                  child: Row(
                    children: [
                      Icon(h.value.passed ? Icons.check_circle : Icons.cancel, size: 18, color: h.value.passed ? AppColors.green : AppColors.orange),
                      const SizedBox(width: 6),
                      Expanded(child: Text('Week ${h.key} • ${formatDate(h.value.time)}', style: AppText.body(12))),
                      Text('${h.value.score}/${h.value.total} (${percentText(h.value.accuracy)})', style: AppText.body(12, weight: FontWeight.w800)),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _tile(String label, String value, Color color) => Expanded(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 3),
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: color, width: 2)),
          child: Column(
            children: [
              Text(value, style: AppText.heading(18, color: color)),
              Text(label, style: AppText.body(10, weight: FontWeight.w800)),
            ],
          ),
        ),
      );
}

/// Stand-alone version (opened from the final results) with a back button.
class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenScaffold(
      seed: 9,
      body: Column(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
              child: IconButton.filled(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.arrow_back_rounded),
                style: IconButton.styleFrom(backgroundColor: AppColors.yellow, foregroundColor: AppColors.woodDark),
              ),
            ),
          ),
          const Expanded(child: ProgressView()),
        ],
      ),
    );
  }
}
