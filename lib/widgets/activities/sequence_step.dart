import 'dart:math';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/quest_model.dart';
import '../../services/scoring_service.dart';
import '../../services/tts_service.dart';
import '../../utils/app_theme.dart';
import '../../utils/text_utils.dart';
import '../custom_button.dart';
import '../progress_bar.dart';
import 'step_controller.dart';

/// Put events in chronological order: numbered slots + shuffled cards.
/// Tools: tap or drag to place, Undo, Clear, Check (first misplaced event gets a clue,
/// the answer is never revealed), visual timeline with replay after success.
class SequenceStep extends StatefulWidget {
  final ActivityStep step;
  final StepController controller;
  const SequenceStep({super.key, required this.step, required this.controller});

  @override
  State<SequenceStep> createState() => _SequenceStepState();
}

class _SequenceStepState extends State<SequenceStep> {
  late final List<SeqItem> items = widget.step.sequence;
  late List<int?> slots;
  late List<int> shuffled;
  final List<List<int?>> history = [];
  late List<bool?> verdict;
  bool solved = false;
  int? replayIdx;
  final Set<int> explored = {};
  final Set<int> expanded = {};
  TtsService? _tts;

  int get n => items.length;

  @override
  void initState() {
    super.initState();
    shuffled = List.generate(n, (i) => i);
    do {
      shuffled.shuffle(Random());
    } while (n > 1 && _isIdentity(shuffled));
    slots = List<int?>.filled(n, null);
    verdict = List<bool?>.filled(n, null);
    widget.controller.check = _check;
    widget.controller.undo = _undo;
    widget.controller.clear = _clear;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _tts = context.read<TtsService>();
  }

  @override
  void dispose() {
    if (replayIdx != null) {
      _tts?.stop(notify: false);
    }
    super.dispose();
  }

  bool _isIdentity(List<int> l) {
    for (var i = 0; i < l.length; i++) {
      if (l[i] != i) return false;
    }
    return true;
  }

  void _snapshot() => history.add(List<int?>.from(slots));

  void _resetVerdict() {
    verdict = List<bool?>.filled(n, null);
    solved = false;
  }

  void _placeFirstEmpty(int item) {
    final k = slots.indexOf(null);
    if (k < 0) return;
    _snapshot();
    setState(() {
      slots[k] = item;
      _resetVerdict();
    });
  }

  void _dropOn(int item, int slot) {
    _snapshot();
    setState(() {
      final from = slots.indexOf(item);
      final occupant = slots[slot];
      if (from >= 0) slots[from] = occupant;
      slots[slot] = item;
      _resetVerdict();
    });
  }

  void _removeSlot(int k) {
    if (slots[k] == null) return;
    _snapshot();
    setState(() {
      slots[k] = null;
      _resetVerdict();
    });
  }

  void _undo() {
    if (history.isEmpty) return;
    setState(() {
      slots = history.removeLast();
      _resetVerdict();
    });
  }

  void _clear() {
    if (slots.every((s) => s == null)) return;
    _snapshot();
    setState(() {
      slots = List<int?>.filled(n, null);
      _resetVerdict();
    });
  }

  StepResult _check() {
    if (slots.contains(null)) {
      return StepResult(
        correct: 0,
        total: n,
        complete: false,
        message: 'Place all $n events first, then press Check Sequence.',
      );
    }
    final correct = ScoringService.sequenceCorrect(slots);
    final pass = ScoringService.passCount(n);
    final acc = ScoringService.accuracy(correct, n);
    setState(() {
      verdict = [for (var k = 0; k < n; k++) slots[k] == k];
      solved = correct == n;
    });
    if (correct == n) {
      return StepResult(
        correct: correct,
        total: n,
        message: 'Excellent work! You arranged the events in the correct order. $correct of $n correct (${percentText(acc)}).',
      );
    }
    final firstWrong = verdict.indexWhere((v) => v == false);
    final clue = items[firstWrong].clue;
    return StepResult(
      correct: correct,
      total: n,
      message:
          'Good try! Reread the story and think about what happened before and after each event. $correct of $n in the right place (${percentText(acc)}). Target: at least $pass of $n.',
      clue: clue.isEmpty ? 'Look at position ${firstWrong + 1}.' : 'Look at position ${firstWrong + 1}: $clue',
    );
  }

  Widget _chip(int item, {required bool inSlot, bool? ok}) {
    final it = items[item];
    final border = ok == true ? AppColors.green : (ok == false ? AppColors.red : AppColors.woodLight);
    final chip = Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 3),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: ok == true ? AppColors.greenLight : (ok == false ? const Color(0xFFFFE3DF) : Colors.white),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: border, width: 2),
      ),
      child: Row(
        children: [
          if (it.emoji.isNotEmpty) ...[Text(it.emoji, style: const TextStyle(fontSize: 18)), const SizedBox(width: 6)],
          Expanded(child: Text(it.title, style: AppText.body(13))),
          if (ok == true) const Icon(Icons.check_circle, size: 18, color: AppColors.green),
          if (ok == false) const Icon(Icons.error_outline, size: 18, color: AppColors.red),
        ],
      ),
    );
    return LongPressDraggable<int>(
      data: item,
      delay: const Duration(milliseconds: 150),
      feedback: Material(
        color: Colors.transparent,
        child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 200), child: chip),
      ),
      childWhenDragging: Opacity(opacity: 0.3, child: chip),
      child: GestureDetector(
        onTap: () {
          if (inSlot) {
            _removeSlot(slots.indexOf(item));
          } else {
            _placeFirstEmpty(item);
          }
        },
        child: chip,
      ),
    );
  }

  Widget _slot(int k) {
    return DragTarget<int>(
      onWillAcceptWithDetails: (d) => true,
      onAcceptWithDetails: (d) => _dropOn(d.data, k),
      builder: (ctx, cand, rej) {
        final item = slots[k];
        return Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 26,
                height: 26,
                margin: const EdgeInsets.only(top: 8, right: 6),
                alignment: Alignment.center,
                decoration: const BoxDecoration(color: AppColors.purple, shape: BoxShape.circle),
                child: Text('${k + 1}', style: AppText.heading(13, color: Colors.white)),
              ),
              Expanded(
                child: item == null
                    ? Container(
                        height: 46,
                        margin: const EdgeInsets.symmetric(vertical: 3),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: cand.isNotEmpty ? const Color(0xFFEDE3FF) : const Color(0xFFFFFBEF),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.woodLight, width: 2),
                        ),
                        child: Text('Drop event here', style: AppText.body(11, color: AppColors.inkSoft)),
                      )
                    : _chip(item, inSlot: true, ok: verdict[k]),
              ),
            ],
          ),
        );
      },
    );
  }

  void _replay(int i) {
    if (!mounted) return;
    final tts = _tts;
    setState(() {
      replayIdx = i;
      explored.add(i);
      expanded.add(i);
    });
    final text = items[i].detail.isEmpty ? items[i].title : items[i].detail;
    tts?.speakSentences('seq-replay-$i', splitSentences(text), onFinished: () {
      if (!mounted || replayIdx == null) return;
      if (i + 1 < n) {
        _replay(i + 1);
      } else {
        setState(() => replayIdx = null);
      }
    });
  }

  Widget _timeline() {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.greenLight,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.green, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Your Visual Timeline', style: AppText.heading(17)),
          const SizedBox(height: 4),
          Text('${explored.length} of $n events explored', style: AppText.body(12)),
          const SizedBox(height: 4),
          AppProgressBar(value: explored.length / n, color: AppColors.green),
          const SizedBox(height: 8),
          for (var i = 0; i < n; i++)
            GestureDetector(
              onTap: () {
                setState(() {
                  explored.add(i);
                  if (!expanded.add(i)) expanded.remove(i);
                });
              },
              child: Container(
                width: double.infinity,
                margin: const EdgeInsets.symmetric(vertical: 3),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: replayIdx == i ? const Color(0xFFFFE066) : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.greenDark, width: 1.5),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      Text('${i + 1}.', style: AppText.heading(15)),
                      const SizedBox(width: 6),
                      Text(items[i].emoji, style: const TextStyle(fontSize: 16)),
                      const SizedBox(width: 6),
                      Expanded(child: Text(items[i].title, style: AppText.body(13, weight: FontWeight.w800))),
                    ]),
                    if (expanded.contains(i) && items[i].detail.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(items[i].detail, style: AppText.body(12)),
                      ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: RoundedButton(
                  label: replayIdx == null ? 'Replay Story' : 'Stop Replay',
                  icon: replayIdx == null ? Icons.replay_rounded : Icons.stop_rounded,
                  kind: replayIdx == null ? BtnKind.blue : BtnKind.orange,
                  fontSize: 14,
                  onPressed: () {
                    if (replayIdx == null) {
                      _replay(0);
                    } else {
                      _tts?.stop();
                      setState(() => replayIdx = null);
                    }
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pool = shuffled.where((i) => !slots.contains(i)).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('What happened first, next, after that, and last?', style: AppText.body(13, color: AppColors.purple, weight: FontWeight.w800)),
        const SizedBox(height: 8),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 11, child: Column(children: [for (var k = 0; k < n; k++) _slot(k)])),
            const SizedBox(width: 8),
            Expanded(
              flex: 9,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(pool.isEmpty ? 'All events placed' : 'Event cards', style: AppText.heading(14, color: AppColors.inkSoft)),
                  for (final i in pool) _chip(i, inSlot: false),
                ],
              ),
            ),
          ],
        ),
        if (solved && widget.step.showTimeline) _timeline(),
      ],
    );
  }
}
