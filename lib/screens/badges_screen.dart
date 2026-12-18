import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/app_provider.dart';
import '../services/badge_service.dart';
import '../utils/app_theme.dart';
import '../widgets/adventure_banner.dart';
import '../widgets/custom_button.dart';

class BadgesView extends StatelessWidget {
  const BadgesView({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>().progress!;
    final badges = BadgeService.allBadges();
    return Column(
      children: [
        const AdventureBanner(title: 'My Badges'),
        Expanded(
          child: GridView.count(
            crossAxisCount: 2,
            padding: const EdgeInsets.all(12),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.05,
            children: [
              for (final b in badges)
                Builder(builder: (ctx) {
                  final earned = p.peek(b.week)?.passed ?? false;
                  return GestureDetector(
                    onTap: () => showDialog<void>(
                      context: ctx,
                      builder: (d) => AlertDialog(
                        backgroundColor: AppColors.parchment,
                        title: Text('${earned ? b.emoji : '🔒'} ${b.name}', style: AppText.heading(22)),
                        content: Text(earned ? 'Earned! ${b.description}' : b.description, style: AppText.body(15)),
                        actions: [RoundedButton(label: 'OK', expand: false, fontSize: 15, onPressed: () => Navigator.of(d).pop())],
                      ),
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: earned ? const Color(0xFFFFF4C2) : const Color(0xFFE5DECB),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: earned ? AppColors.yellowDark : AppColors.parchmentDark, width: 3),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(earned ? b.emoji : '🔒', style: TextStyle(fontSize: 44, color: earned ? null : Colors.grey)),
                          const SizedBox(height: 4),
                          Text(b.name, textAlign: TextAlign.center, style: AppText.heading(15, color: earned ? AppColors.ink : AppColors.inkSoft)),
                          Text('Week ${b.week}', style: AppText.body(11, color: AppColors.inkSoft)),
                        ],
                      ),
                    ),
                  );
                }),
            ],
          ),
        ),
      ],
    );
  }
}
