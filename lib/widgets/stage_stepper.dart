import 'package:flutter/material.dart';

import '../utils/app_theme.dart';

/// Shows where the learner is in Read → Learn → Explore → Simulate → Play.
class StageStepper extends StatelessWidget {
  final String current; // story | learn | explore | simulate | play
  const StageStepper({super.key, required this.current});

  static const stages = [
    ['story', 'Read', '📖'],
    ['learn', 'Learn', '💡'],
    ['explore', 'Explore', '🧭'],
    ['simulate', 'Simulate', '🧩'],
    ['play', 'Play', '🎮'],
  ];

  @override
  Widget build(BuildContext context) {
    final idx = stages.indexWhere((s) => s[0] == current);
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < stages.length; i++) ...[
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 30,
                height: 30,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: i < idx ? AppColors.green : (i == idx ? AppColors.yellow : const Color(0xFFEFE3BF)),
                  border: Border.all(color: AppColors.woodDark, width: 2),
                ),
                child: i < idx
                    ? const Icon(Icons.check, size: 16, color: Colors.white)
                    : Text(stages[i][2], style: const TextStyle(fontSize: 14)),
              ),
              Text(stages[i][1], style: AppText.body(10, weight: FontWeight.w800)),
            ],
          ),
          if (i < stages.length - 1)
            Container(width: 14, height: 3, margin: const EdgeInsets.only(bottom: 14), color: AppColors.woodLight),
        ],
      ],
    ),
    );
  }
}
