import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/quest_model.dart';
import '../../providers/app_provider.dart';
import '../../utils/app_theme.dart';
import 'step_controller.dart';

/// Written responses (sentence starters, organizers). Saved for teacher review, never auto-graded.
class TextStep extends StatefulWidget {
  final ActivityStep step;
  final StepController controller;
  final Quest quest;
  final String stage;
  final int stepIndex;
  const TextStep({
    super.key,
    required this.step,
    required this.controller,
    required this.quest,
    required this.stage,
    required this.stepIndex,
  });

  @override
  State<TextStep> createState() => _TextStepState();
}

class _TextStepState extends State<TextStep> {
  late final List<TextEditingController> ctrls;
  bool saved = false;

  @override
  void initState() {
    super.initState();
    ctrls = [for (final _ in widget.step.prompts) TextEditingController()];
    widget.controller.check = _check;
  }

  @override
  void dispose() {
    for (final c in ctrls) {
      c.dispose();
    }
    super.dispose();
  }

  StepResult _check() {
    for (final c in ctrls) {
      if (c.text.trim().length < 3) {
        return const StepResult(
          correct: 0,
          total: 0,
          graded: false,
          complete: false,
          message: 'Please write an answer in every box first.',
        );
      }
    }
    final app = context.read<AppProvider>();
    for (var i = 0; i < ctrls.length; i++) {
      app.saveResponse(widget.quest.week, '${widget.stage}-${widget.stepIndex}-$i',
          '${widget.step.title}: ${widget.step.prompts[i].label}', ctrls[i].text.trim());
    }
    setState(() => saved = true);
    return const StepResult(
      correct: 0,
      total: 0,
      graded: false,
      message: 'Saved! Your teacher can read your answers. You may still edit them and press Save again.',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < ctrls.length; i++) ...[
          Text(widget.step.prompts[i].label, style: AppText.heading(15)),
          if (widget.step.prompts[i].hint.isNotEmpty)
            Text(widget.step.prompts[i].hint, style: AppText.body(12, color: AppColors.inkSoft)),
          const SizedBox(height: 4),
          TextField(
            controller: ctrls[i],
            minLines: 2,
            maxLines: 5,
            style: AppText.body(14),
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: AppColors.woodLight, width: 2),
              ),
              contentPadding: const EdgeInsets.all(10),
            ),
          ),
          const SizedBox(height: 10),
        ],
        if (saved && widget.step.modelAnswer != null)
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFE7F1FF),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.blue, width: 2),
            ),
            child: Text(widget.step.modelAnswer!, style: AppText.body(13)),
          ),
      ],
    );
  }
}
