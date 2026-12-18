import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/app_provider.dart';
import '../utils/app_constants.dart';
import '../utils/app_theme.dart';
import '../widgets/adventure_banner.dart';
import '../widgets/custom_button.dart';
import '../widgets/story_card.dart';
import 'splash_screen.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppProvider>();
    final u = app.user!;
    final p = app.progress!;
    return ListView(
      padding: const EdgeInsets.only(bottom: 20),
      children: [
        const AdventureBanner(title: 'My Profile'),
        ParchmentPanel(
          child: Column(
            children: [
              Container(
                width: 90,
                height: 90,
                alignment: Alignment.center,
                decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, border: Border.all(color: AppColors.purple, width: 4)),
                child: Text(u.avatar, style: const TextStyle(fontSize: 52)),
              ),
              const SizedBox(height: 8),
              Text(u.name, style: AppText.heading(24)),
              Text(u.grade, style: AppText.body(13, color: AppColors.inkSoft)),
              const SizedBox(height: 10),
              Text('${p.totalXp} XP • ${p.badgeCount} badges • ${p.completedCount}/${AppConstants.totalQuests} quests', style: AppText.body(14, weight: FontWeight.w800)),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 6),
          child: RoundedButton(
            label: 'Log Out',
            icon: Icons.logout_rounded,
            kind: BtnKind.orange,
            onPressed: () {
              context.read<AppProvider>().logout();
              Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute<void>(builder: (_) => const SplashScreen()), (r) => false);
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 6),
          child: RoundedButton(
            label: 'Reset My Progress',
            icon: Icons.restart_alt_rounded,
            kind: BtnKind.light,
            fontSize: 15,
            onPressed: () async {
              final ok = await showDialog<bool>(
                context: context,
                builder: (ctx) => AlertDialog(
                  backgroundColor: AppColors.parchment,
                  title: Text('Reset all progress?', style: AppText.heading(20)),
                  content: Text('This deletes your XP, badges, attempts, and written answers on this device. It cannot be undone.', style: AppText.body(14)),
                  actions: [
                    TextButton(onPressed: () => Navigator.of(ctx).pop(false), child: const Text('Cancel')),
                    TextButton(onPressed: () => Navigator.of(ctx).pop(true), child: const Text('Reset')),
                  ],
                ),
              );
              if (ok == true && context.mounted) {
                await context.read<AppProvider>().resetMyProgress();
              }
            },
          ),
        ),
      ],
    );
  }
}
