import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/quest_data.dart';
import '../providers/app_provider.dart';
import '../utils/app_theme.dart';
import '../widgets/adventure_banner.dart';
import '../widgets/progress_bar.dart';
import 'student_dashboard.dart';

/// Quests tab: all eight weekly quests as cards (locked / current / completed).
class QuestsListView extends StatelessWidget {
  const QuestsListView({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>().progress!;
    final current = p.currentWeek;
    return Column(
      children: [
        const AdventureBanner(title: 'All Quests'),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(12, 4, 12, 16),
            itemCount: allQuests.length,
            itemBuilder: (ctx, i) {
              final q = allQuests[i];
              final qp = p.peek(q.week);
              final done = qp?.passed ?? false;
              final unlocked = p.isUnlocked(q.week);
              final isCurrent = q.week == current && unlocked;
              return GestureDetector(
                onTap: () => openQuest(context, q),
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 5),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: unlocked ? AppColors.parchment : const Color(0xFFE5DECB),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: isCurrent ? AppColors.orange : AppColors.parchmentDark, width: isCurrent ? 3.5 : 2.5),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: done ? AppColors.green : (unlocked ? AppColors.yellow : Colors.grey.shade400),
                          border: Border.all(color: AppColors.woodDark, width: 2),
                        ),
                        child: done
                            ? const Icon(Icons.check_rounded, color: Colors.white, size: 28)
                            : (unlocked ? Text('${q.week}', style: AppText.heading(22)) : const Icon(Icons.lock_rounded, color: Colors.white)),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Week ${q.week} — ${q.topic}', style: AppText.heading(16)),
                            Text(q.storyTitle, style: AppText.body(12, color: AppColors.inkSoft)),
                            if (unlocked) ...[
                              const SizedBox(height: 4),
                              AppProgressBar(
                                value: done ? 1 : (qp == null ? 0 : qp.openedParagraphs.length / q.story.paragraphs.length * 0.5),
                                height: 8,
                                color: done ? AppColors.green : AppColors.purple,
                              ),
                            ],
                          ],
                        ),
                      ),
                      Text(done ? q.badgeEmoji : (unlocked ? '▶️' : '🔒'), style: const TextStyle(fontSize: 24)),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
