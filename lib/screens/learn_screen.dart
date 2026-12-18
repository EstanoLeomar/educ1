import 'package:flutter/material.dart';

import '../models/quest_model.dart';
import '../utils/app_theme.dart';
import '../widgets/adventure_banner.dart';
import '../widgets/custom_button.dart';
import '../widgets/progress_bar.dart';
import '../widgets/screen_scaffold.dart';
import '../widgets/speaker_button.dart';
import '../widgets/stage_stepper.dart';
import '../widgets/story_card.dart';
import 'quest_flow.dart';

/// LEARN: first card shows the official competency chunk and objectives; the following
/// cards explain the key ideas with examples from the week's story. Every card can be read aloud.
class LearnScreen extends StatefulWidget {
  final Quest quest;
  const LearnScreen({super.key, required this.quest});

  @override
  State<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends State<LearnScreen> {
  int page = 0;

  Quest get q => widget.quest;
  int get count => q.learnCards.length + 1;

  String _speech(int i) {
    if (i == 0) {
      return 'Learning goal. ${q.competencyChunk} By the end of this quest you should be able to: ${q.objectives.join(' ')}';
    }
    final c = q.learnCards[i - 1];
    return '${c.title}. ${c.body}${c.example == null ? '' : ' Example from the story. ${c.example}'}';
  }

  Widget _goalCard() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(child: Text('🎯', style: const TextStyle(fontSize: 42))),
        Center(child: Text('Discover the Story', style: AppText.heading(24))),
        const SizedBox(height: 10),
        Text('Learning competency', style: AppText.heading(16, color: AppColors.purple)),
        Text(q.competencyChunk, style: AppText.body(15)),
        const SizedBox(height: 10),
        Text('Learning objectives', style: AppText.heading(16, color: AppColors.purple)),
        for (final o in q.objectives)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('✅ '),
              Expanded(child: Text(o, style: AppText.body(14))),
            ]),
          ),
      ],
    );
  }

  Widget _card(LearnCard c) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(child: Text(c.emoji, style: const TextStyle(fontSize: 48))),
        Center(child: Text(c.title, textAlign: TextAlign.center, style: AppText.heading(24))),
        const SizedBox(height: 10),
        Text(c.body, style: AppText.body(16)),
        if (c.example != null) ...[
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.greenLight,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.green, width: 2),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Example from the story', style: AppText.heading(15, color: AppColors.greenDark)),
                Text(c.example!, style: AppText.body(15)),
              ],
            ),
          ),
        ],
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final last = page == count - 1;
    return ScreenScaffold(
      seed: q.week + 30,
      body: Column(
        children: [
          AdventureBanner(title: 'LEARN', onBack: () => QuestFlow.exitToDashboard(context)),
          Expanded(
            child: SingleChildScrollView(
              child: ParchmentPanel(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const StageStepper(current: 'learn'),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(child: AppProgressBar(value: (page + 1) / count, height: 8)),
                        const SizedBox(width: 8),
                        Text('${page + 1}/$count', style: AppText.body(12, color: AppColors.inkSoft)),
                        const SizedBox(width: 8),
                        SpeakerButton(id: 'learn-${q.week}-$page', text: _speech(page), size: 40),
                      ],
                    ),
                    const SizedBox(height: 12),
                    page == 0 ? _goalCard() : _card(q.learnCards[page - 1]),
                  ],
                ),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
            decoration: const BoxDecoration(color: AppColors.parchment, border: Border(top: BorderSide(color: AppColors.woodLight, width: 3))),
            child: Row(
              children: [
                Expanded(child: RoundedButton(label: 'Previous', icon: Icons.arrow_back_rounded, kind: BtnKind.light, fontSize: 15, onPressed: page > 0 ? () => setState(() => page--) : null)),
                const SizedBox(width: 10),
                Expanded(
                  child: RoundedButton(
                    label: last ? 'Go to EXPLORE' : 'Next',
                    icon: Icons.arrow_forward_rounded,
                    fontSize: 15,
                    onPressed: () {
                      if (last) {
                        QuestFlow.go(context, q, 'explore');
                      } else {
                        setState(() => page++);
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
