import 'dart:math';

import 'package:flutter/material.dart';

import '../../models/quest_model.dart';
import '../../utils/app_theme.dart';
import 'step_controller.dart';

/// Drag-and-drop classification. Long-press and drag a card, or tap a card and then tap a category.
class SortStep extends StatefulWidget {
  final ActivityStep step;
  final StepController controller;
  const SortStep({super.key, required this.step, required this.controller});

  @override
  State<SortStep> createState() => _SortStepState();
}

class _SortStepState extends State<SortStep> {
  late final List<SortCardData> cards = widget.step.cards;
  late final List<int> order;
  final Map<int, String> placed = {};
  final Map<int, bool> verdict = {};
  int? selected;

  @override
  void initState() {
    super.initState();
    order = List.generate(cards.length, (i) => i)..shuffle(Random());
    widget.controller.check = _check;
  }

  StepResult _check() {
    if (placed.length < cards.length) {
      return StepResult(
        correct: 0,
        total: cards.length,
        complete: false,
        message: 'Place every card in a category first, then check your answers.',
      );
    }
    var ok = 0;
    verdict.clear();
    for (var i = 0; i < cards.length; i++) {
      final good = placed[i] == cards[i].category;
      verdict[i] = good;
      if (good) ok++;
    }
    setState(() {});
    if (ok == cards.length) {
      return StepResult(correct: ok, total: cards.length, message: 'Great job! Every card is in the right place.');
    }
    return StepResult(
      correct: ok,
      total: cards.length,
      message: '$ok of ${cards.length} cards are correct. Reread the story and try again.',
      clue: 'Cards marked in red are not in the right group yet. Tap one to take it out, then think about where it belongs.',
    );
  }

  void _put(int card, String cat) {
    setState(() {
      placed[card] = cat;
      verdict.remove(card);
      selected = null;
    });
  }

  Widget _card(int i, bool inBox) {
    final c = cards[i];
    final v = verdict[i];
    final sel = selected == i;
    final border = sel
        ? AppColors.purple
        : (v == true ? AppColors.green : (v == false ? AppColors.red : AppColors.woodLight));
    final bg = v == true ? AppColors.greenLight : (v == false ? const Color(0xFFFFE3DF) : Colors.white);
    final chip = Container(
      margin: const EdgeInsets.symmetric(vertical: 3),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: border, width: sel ? 3 : 2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (c.emoji.isNotEmpty) ...[Text(c.emoji, style: const TextStyle(fontSize: 18)), const SizedBox(width: 6)],
          Flexible(child: Text(c.text, style: AppText.body(13))),
          if (v == true) const Padding(padding: EdgeInsets.only(left: 4), child: Icon(Icons.check_circle, size: 18, color: AppColors.green)),
          if (v == false) const Padding(padding: EdgeInsets.only(left: 4), child: Icon(Icons.error_outline, size: 18, color: AppColors.red)),
        ],
      ),
    );
    if (v == true) return chip;
    return LongPressDraggable<int>(
      data: i,
      delay: const Duration(milliseconds: 150),
      feedback: Material(
        color: Colors.transparent,
        child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 190), child: chip),
      ),
      childWhenDragging: Opacity(opacity: 0.3, child: chip),
      child: GestureDetector(
        onTap: () {
          setState(() {
            if (inBox) {
              placed.remove(i);
              verdict.remove(i);
              selected = null;
            } else {
              selected = selected == i ? null : i;
            }
          });
        },
        child: chip,
      ),
    );
  }

  Widget _categoryBox(String cat) {
    final inside = [
      for (var i = 0; i < cards.length; i++)
        if (placed[i] == cat) i
    ];
    return DragTarget<int>(
      onWillAcceptWithDetails: (d) => true,
      onAcceptWithDetails: (d) => _put(d.data, cat),
      builder: (ctx, cand, rej) => GestureDetector(
        onTap: () {
          if (selected != null) _put(selected!, cat);
        },
        child: Container(
          width: double.infinity,
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: cand.isNotEmpty ? const Color(0xFFEDE3FF) : const Color(0xFFFFFBEF),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: selected != null ? AppColors.purple : AppColors.woodLight, width: 2),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(cat, style: AppText.heading(14)),
              if (inside.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Text(selected != null ? 'Tap to place here' : 'Drop cards here',
                      style: AppText.body(12, color: AppColors.inkSoft)),
                )
              else
                for (final i in inside) _card(i, true),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pool = order.where((i) => !placed.containsKey(i)).toList();
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 11, child: Column(children: [for (final cat in widget.step.categories) _categoryBox(cat)])),
        const SizedBox(width: 8),
        Expanded(
          flex: 9,
          child: DragTarget<int>(
            onWillAcceptWithDetails: (d) => true,
            onAcceptWithDetails: (d) {
              setState(() {
                placed.remove(d.data);
                verdict.remove(d.data);
              });
            },
            builder: (ctx, cand, rej) => Container(
              constraints: const BoxConstraints(minHeight: 120),
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: cand.isNotEmpty ? const Color(0x22000000) : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(pool.isEmpty ? 'All cards placed' : 'Cards', style: AppText.heading(14, color: AppColors.inkSoft)),
                  for (final i in pool) _card(i, false),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
