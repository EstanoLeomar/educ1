import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/quest_model.dart';
import '../providers/app_provider.dart';
import '../widgets/bottom_navigation.dart';
import '../widgets/screen_scaffold.dart';
import 'badges_screen.dart';
import 'profile_screen.dart';
import 'progress_screen.dart';
import 'quest_intro_screen.dart';
import 'quest_map_screen.dart';
import 'quests_list_screen.dart';

/// Opens a quest if it is unlocked; otherwise explains why it is locked.
void openQuest(BuildContext context, Quest q) {
  final app = context.read<AppProvider>();
  final p = app.progress;
  if (p == null) return;
  if (!p.isUnlocked(q.week)) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Locked! Complete Week ${q.week - 1} (reach the mastery target) to unlock Week ${q.week}.')),
    );
    return;
  }
  Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => QuestIntroScreen(quest: q)));
}

class StudentDashboard extends StatefulWidget {
  const StudentDashboard({super.key});

  @override
  State<StudentDashboard> createState() => _StudentDashboardState();
}

class _StudentDashboardState extends State<StudentDashboard> {
  int tab = 0;

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppProvider>();
    if (!app.isStudent) {
      // Teachers (or signed-out users) can never see the student area.
      return const Scaffold(body: Center(child: Text('Student access only.')));
    }
    return ScreenScaffold(
      seed: 3,
      bottom: AppBottomNav(index: tab, onTap: (i) => setState(() => tab = i)),
      body: IndexedStack(
        index: tab,
        children: const [
          QuestMapView(),
          QuestsListView(),
          BadgesView(),
          ProgressView(),
          ProfileView(),
        ],
      ),
    );
  }
}
