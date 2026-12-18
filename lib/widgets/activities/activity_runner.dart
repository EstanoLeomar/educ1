import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/quest_model.dart';
import '../../providers/app_provider.dart';
import '../../utils/app_theme.dart';
import '../adventure_banner.dart';
import '../custom_button.dart';
import '../reread_sheet.dart';
import '../stage_stepper.dart';
import '../story_card.dart';
import 'choice_step.dart';
import 'sequence_step.dart';
import 'sort_step.dart';
import 'step_controller.dart';
import 'text_step.dart';

/// Shared engine for the EXPLORE and SIMULATE screens: walks through the steps of an
/// ActivityDef with Hint, Reread Story, Check, Reset and Continue controls.
class ActivityRunner extends StatefulWidget {
  final Quest quest;
  final String stage; // 'explore' | 'simulate'
  final String bannerTitle;
  final ActivityDef def;
  final VoidCallback onBack;
  final VoidCallback onFinished;

  const ActivityRunner({
    super.key,
    required this.quest,
    required this.stage,
    required this.bannerTitle,
    required this.def,
    required this.onBack,
    required this.onFinished,
  });

  @override
  State<ActivityRunner> createState() => _ActivityRunnerState();
}

class _ActivityRunnerState extends State<ActivityRunner> {
  int step = 0;
  final Map<int, StepController> ctrls = {};
  final Map<int, StepResult> results = {};
  final Map<int, int> resets = {};
  final Map<int, int> hintIdx = {};
  String? hintText;

  List<ActivityStep> get steps => widget.def.steps;
  ActivityStep get cur => steps[step];
  StepController _ctrl(int i) => ctrls.putIfAbsent(i, () => StepController());

  Widget _stepWidget(int i) {
    final s = steps[i];
    final key = ValueKey('${widget.stage}-$i-${resets[i] ?? 0}');
    final c = _ctrl(i);
    switch (s.type) {
      case StepType.sort:
        return SortStep(key: key, step: s, controller: c);
      case StepType.sequence:
        return SequenceStep(key: key, step: s, controller: c);
      case StepType.choice:
        return ChoiceStep(key: key, step: s, controller: c);
      case StepType.text:
        return TextStep(key: key, step: s, controller: c, quest: widget.quest, stage: widget.stage, stepIndex: i);
    }
  }

  void _check() {
    final r = _ctrl(step).check?.call();
    if (r == null) return;
    setState(() => results[step] = r);
    if (r.graded && r.complete) {
      context.read<AppProvider>().recordStep(widget.quest.week, widget.stage, step, r.correct, r.total);
    }
  }

  void _reset() {
    setState(() {
      results.remove(step);
      hintText = null;
      resets[step] = (resets[step] ?? 0) + 1;
      ctrls.remove(step);
    });
  }

  void _hint() {
    final hints = cur.hints;
    setState(() {
      if (hints.isEmpty) {
        hintText = 'Reread the story and look for clues that answer the question.';
      } else {
        final i = hintIdx[step] ?? 0;
        hintText = hints[i % hints.length];
        hintIdx[step] = i + 1;
      }
    });
  }

  Future<void> _next() async {
    if (step < steps.length - 1) {
      setState(() {
        step++;
        hintText = null;
      });
      return;
    }
    if (widget.def.summary.isNotEmpty) {
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          backgroundColor: AppColors.parchment,
          title: Text('Your Completed Story Map', style: AppText.heading(20)),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [for (final d in widget.def.summary) StoryCard(emoji: '📌', title: d.label, body: d.text)],
            ),
          ),
          actions: [
            RoundedButton(label: 'Continue', expand: false, fontSize: 15, onPressed: () => Navigator.of(ctx).pop()),
          ],
        ),
      );
    }
    if (!mounted) return;
    widget.onFinished();
  }

  @override
  Widget build(BuildContext context) {
    final result = results[step];
    final last = step == steps.length - 1;
    final isSeq = cur.type == StepType.sequence;
    final isText = cur.type == StepType.text;
    return Column(
      children: [
        AdventureBanner(title: widget.bannerTitle, onBack: widget.onBack),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 8),
            child: Column(
              children: [
                ParchmentPanel(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      StageStepper(current: widget.stage),
                      const SizedBox(height: 8),
                      Center(child: Text(widget.def.title, textAlign: TextAlign.center, style: AppText.heading(21))),
                      if (steps.length > 1)
                        Center(child: Text('Step ${step + 1} of ${steps.length}: ${cur.title}', style: AppText.body(12, color: AppColors.purple, weight: FontWeight.w800))),
                      const SizedBox(height: 4),
                      Text(step == 0 && widget.def.intro.isNotEmpty ? '${widget.def.intro}\n${cur.instruction}' : cur.instruction,
                          style: AppText.body(13, color: AppColors.inkSoft)),
                      const SizedBox(height: 10),
                      _stepWidget(step),
                      if (hintText != null)
                        Container(
                          width: double.infinity,
                          margin: const EdgeInsets.only(top: 8),
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF4C2),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: AppColors.yellowDark, width: 2),
                          ),
                          child: Text('💡 Hint: $hintText', style: AppText.body(13, weight: FontWeight.w800)),
                        ),
                      if (result != null)
                        Container(
                          width: double.infinity,
                          margin: const EdgeInsets.only(top: 8),
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: result.perfect || (!result.graded && result.complete)
                                ? AppColors.greenLight
                                : const Color(0xFFFFEBD6),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: result.perfect || (!result.graded && result.complete) ? AppColors.green : AppColors.orange,
                              width: 2,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(result.message, style: AppText.body(13, weight: FontWeight.w800)),
                              if (result.clue != null) ...[
                                const SizedBox(height: 4),
                                Text(result.clue!, style: AppText.body(13, color: AppColors.orangeDark)),
                              ],
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.fromLTRB(8, 8, 8, 10),
          decoration: const BoxDecoration(
            color: AppColors.parchment,
            border: Border(top: BorderSide(color: AppColors.woodLight, width: 3)),
          ),
          child: Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              RoundedButton(label: 'Hint', icon: Icons.lightbulb_rounded, kind: BtnKind.yellow, expand: false, fontSize: 14, onPressed: _hint),
              RoundedButton(label: 'Reread', icon: Icons.menu_book_rounded, kind: BtnKind.light, expand: false, fontSize: 14, onPressed: () => showRereadSheet(context, widget.quest)),
              if (isSeq) ...[
                RoundedButton(label: 'Undo', icon: Icons.undo_rounded, kind: BtnKind.light, expand: false, fontSize: 14, onPressed: () => _ctrl(step).undo?.call()),
                RoundedButton(label: 'Clear Timeline', icon: Icons.delete_sweep_rounded, kind: BtnKind.light, expand: false, fontSize: 14, onPressed: () => _ctrl(step).clear?.call()),
              ] else
                RoundedButton(label: 'Reset', icon: Icons.refresh_rounded, kind: BtnKind.light, expand: false, fontSize: 14, onPressed: _reset),
              RoundedButton(
                label: isSeq ? 'Check Sequence' : (isText ? 'Save Answers' : 'Check Answers'),
                icon: Icons.check_circle_rounded,
                kind: BtnKind.green,
                expand: false,
                fontSize: 14,
                onPressed: _check,
              ),
              RoundedButton(
                label: last ? 'Finish' : 'Continue',
                icon: Icons.arrow_forward_rounded,
                kind: BtnKind.purple,
                expand: false,
                fontSize: 14,
                onPressed: (result != null && result.complete) ? _next : null,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
