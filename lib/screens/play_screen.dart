import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/quest_data.dart';
import '../models/question_model.dart';
import '../models/quest_model.dart';
import '../providers/app_provider.dart';
import '../utils/app_constants.dart';
import '../utils/app_theme.dart';
import '../widgets/adventure_banner.dart';
import '../widgets/custom_button.dart';
import '../widgets/progress_bar.dart';
import '../widgets/screen_scaffold.dart';
import '../widgets/story_card.dart';
import 'quest_flow.dart';
import 'results_screen.dart';

/// PLAY: the weekly multiple-choice assessment built from the document's items and answer key.
class PlayScreen extends StatefulWidget {
  final Quest quest;
  const PlayScreen({super.key, required this.quest});

  @override
  State<PlayScreen> createState() => _PlayScreenState();
}

class _PlayScreenState extends State<PlayScreen> {
  late final List<Question> items;
  late final List<int> answers;
  int i = 0;
  int? selected;
  bool submitted = false;
  bool finishing = false;

  @override
  void initState() {
    super.initState();
    items = QuestData.challenge(widget.quest);
    answers = List<int>.filled(items.length, -1);
  }

  void _submit() {
    if (selected == null || submitted) return;
    setState(() {
      answers[i] = selected!;
      submitted = true;
    });
  }

  void _next() {
    if (i < items.length - 1) {
      setState(() {
        i++;
        selected = null;
        submitted = false;
      });
      return;
    }
    if (finishing) return; // guards against double taps creating two attempts
    finishing = true;
    final outcome = context.read<AppProvider>().submitAttempt(widget.quest, items, answers);
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => ResultsScreen(quest: widget.quest, outcome: outcome)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final q = items[i];
    final correct = submitted && answers[i] == q.answer;
    return ScreenScaffold(
      seed: widget.quest.week + 60,
      body: Column(
        children: [
          AdventureBanner(title: 'PLAY', onBack: () => QuestFlow.exitToDashboard(context)),
          Expanded(
            child: SingleChildScrollView(
              child: ParchmentPanel(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(child: Text(widget.quest.playTitle, textAlign: TextAlign.center, style: AppText.heading(21))),
                    Center(child: Text('Items 1–${items.length}', style: AppText.body(12, color: AppColors.inkSoft))),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Text('Item ${i + 1} of ${items.length}', style: AppText.body(13, weight: FontWeight.w800)),
                        const SizedBox(width: 10),
                        Expanded(child: AppProgressBar(value: (i + (submitted ? 1 : 0)) / items.length, height: 10)),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(color: const Color(0xFFFFFBEF), borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.woodLight, width: 2)),
                      child: Text(q.text, style: AppText.body(16, weight: FontWeight.w800)),
                    ),
                    const SizedBox(height: 8),
                    for (var o = 0; o < q.options.length; o++) _option(q, o),
                    const SizedBox(height: 6),
                    if (submitted)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: correct ? AppColors.greenLight : const Color(0xFFFFEBD6),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: correct ? AppColors.green : AppColors.orange, width: 2),
                        ),
                        child: Text(
                          correct
                              ? 'Great job! That is correct. You earn ${AppConstants.xpPerCorrect} XP for each correct answer.'
                              : 'Not quite! Review the story and look for clues that help answer this question.',
                          style: AppText.body(14, weight: FontWeight.w800),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 6, 24, 14),
            child: submitted
                ? RoundedButton(
                    label: i == items.length - 1 ? 'See My Results' : 'Next',
                    icon: i == items.length - 1 ? Icons.emoji_events_rounded : Icons.arrow_forward_rounded,
                    kind: i == items.length - 1 ? BtnKind.green : BtnKind.purple,
                    fontSize: 20,
                    onPressed: _next,
                  )
                : RoundedButton(label: 'Submit', fontSize: 20, onPressed: selected == null ? null : _submit),
          ),
        ],
      ),
    );
  }

  Widget _option(Question q, int o) {
    final isSel = selected == o;
    Color border = AppColors.woodLight;
    Color bg = Colors.white;
    if (submitted) {
      if (answers[i] == o) {
        final ok = o == q.answer;
        border = ok ? AppColors.green : AppColors.orange;
        bg = ok ? AppColors.greenLight : const Color(0xFFFFE9CF);
      }
    } else if (isSel) {
      border = AppColors.purple;
      bg = const Color(0xFFEDE3FF);
    }
    return GestureDetector(
      onTap: submitted ? null : () => setState(() => selected = o),
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(16), border: Border.all(color: border, width: isSel || (submitted && answers[i] == o) ? 3 : 2)),
        child: Row(
          children: [
            Text('${String.fromCharCode(65 + o)}.', style: AppText.heading(17, color: AppColors.purple)),
            const SizedBox(width: 10),
            Expanded(child: Text(q.options[o], style: AppText.body(15))),
          ],
        ),
      ),
    );
  }
}
