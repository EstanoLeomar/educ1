import 'dart:math';

import 'package:flutter/material.dart';

import '../../models/quest_model.dart';
import '../../utils/app_theme.dart';
import 'step_controller.dart';

/// Scenario / story-map / matching questions. Options are shuffled; learners may change
/// answers before and after checking. Single or multiple selection per item.
class ChoiceStep extends StatefulWidget {
  final ActivityStep step;
  final StepController controller;
  const ChoiceStep({super.key, required this.step, required this.controller});

  @override
  State<ChoiceStep> createState() => _ChoiceStepState();
}

class _ChoiceStepState extends State<ChoiceStep> {
  late final List<ChoiceItem> items = widget.step.choices;
  late final List<List<int>> order;
  final Map<int, Set<int>> sel = {};
  final Map<int, bool> verdict = {};

  @override
  void initState() {
    super.initState();
    final rnd = Random();
    order = [
      for (final it in items) (List.generate(it.options.length, (j) => j)..shuffle(rnd)),
    ];
    widget.controller.check = _check;
  }

  StepResult _check() {
    for (var i = 0; i < items.length; i++) {
      if ((sel[i] ?? {}).isEmpty) {
        return StepResult(
          correct: 0,
          total: items.length,
          complete: false,
          message: 'Answer every question first, then check your answers.',
        );
      }
    }
    var ok = 0;
    verdict.clear();
    for (var i = 0; i < items.length; i++) {
      final good = _sameSet(sel[i]!, items[i].answers.toSet());
      verdict[i] = good;
      if (good) ok++;
    }
    setState(() {});
    if (ok == items.length) {
      return StepResult(correct: ok, total: items.length, message: 'Great job! All your answers are correct.');
    }
    return StepResult(
      correct: ok,
      total: items.length,
      message: '$ok of ${items.length} correct. Reread the story, read the clue under each item marked “Try again”, and change your answer.',
    );
  }

  bool _sameSet(Set<int> a, Set<int> b) => a.length == b.length && a.containsAll(b);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < items.length; i++) _item(i),
      ],
    );
  }

  Widget _item(int i) {
    final it = items[i];
    final v = verdict[i];
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: v == true ? AppColors.greenLight : (v == false ? const Color(0xFFFFF0E0) : const Color(0xFFFFFBEF)),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: v == true ? AppColors.green : (v == false ? AppColors.orange : AppColors.woodLight), width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (it.label.isNotEmpty)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
              margin: const EdgeInsets.only(bottom: 4),
              decoration: BoxDecoration(color: AppColors.purple, borderRadius: BorderRadius.circular(10)),
              child: Text(it.label, style: AppText.heading(13, color: Colors.white)),
            ),
          Text(it.prompt, style: AppText.body(14, weight: FontWeight.w800)),
          if (it.multi) Text('Choose ${it.answers.length}.', style: AppText.body(12, color: AppColors.purple)),
          const SizedBox(height: 6),
          for (final o in order[i]) _option(i, o),
          if (v == false && it.clue.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text('Try again. Clue: ${it.clue}', style: AppText.body(12, color: AppColors.orangeDark, weight: FontWeight.w800)),
            ),
        ],
      ),
    );
  }

  Widget _option(int i, int o) {
    final it = items[i];
    final selected = (sel[i] ?? {}).contains(o);
    final v = verdict[i];
    Color border = AppColors.woodLight;
    Color bg = Colors.white;
    if (selected) {
      border = v == true ? AppColors.green : (v == false ? AppColors.orange : AppColors.purple);
      bg = v == true ? AppColors.greenLight : (v == false ? const Color(0xFFFFE9CF) : const Color(0xFFEDE3FF));
    }
    return GestureDetector(
      onTap: () {
        setState(() {
          final cur = sel.putIfAbsent(i, () => <int>{});
          if (it.multi) {
            if (!cur.add(o)) cur.remove(o);
          } else {
            cur
              ..clear()
              ..add(o);
          }
          verdict.remove(i);
        });
      },
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.symmetric(vertical: 3),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(12), border: Border.all(color: border, width: selected ? 2.5 : 1.5)),
        child: Row(
          children: [
            Icon(
              it.multi
                  ? (selected ? Icons.check_box_rounded : Icons.check_box_outline_blank_rounded)
                  : (selected ? Icons.radio_button_checked : Icons.radio_button_unchecked),
              size: 20,
              color: selected ? border : AppColors.inkSoft,
            ),
            const SizedBox(width: 8),
            Expanded(child: Text(it.options[o], style: AppText.body(13))),
          ],
        ),
      ),
    );
  }
}
