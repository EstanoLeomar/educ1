import 'package:flutter/material.dart';

import '../utils/app_theme.dart';

enum QuestState { locked, current, completed }

/// Stone-sign marker for the quest map ("Week 1" with a state icon).
/// [width] is chosen by the map from the available screen width; the content scales down
/// to fit, so it can never overflow.
class QuestNode extends StatelessWidget {
  final int week;
  final QuestState state;
  final VoidCallback onTap;
  final double width;
  const QuestNode({
    super.key,
    required this.week,
    required this.state,
    required this.onTap,
    this.width = 100,
  });

  @override
  Widget build(BuildContext context) {
    final locked = state == QuestState.locked;
    final current = state == QuestState.current;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: 44,
        padding: const EdgeInsets.symmetric(horizontal: 6),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: locked
                ? const [Color(0xFFEDE6D6), Color(0xFFCFC6B0)]
                : (current ? const [Color(0xFFFFF3B0), Color(0xFFFFD84D)] : const [Color(0xFFE7F7DF), Color(0xFFB9E3A8)]),
          ),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: current ? AppColors.orange : AppColors.woodLight, width: current ? 3.5 : 2.5),
          boxShadow: [
            BoxShadow(
              color: current ? const Color(0xAAFFC61A) : const Color(0x55000000),
              blurRadius: current ? 14 : 4,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                locked ? Icons.lock_rounded : (current ? Icons.play_circle_fill_rounded : Icons.check_circle_rounded),
                size: 22,
                color: locked ? AppColors.inkSoft : (current ? AppColors.green : AppColors.greenDark),
              ),
              const SizedBox(width: 5),
              Text('Week $week', maxLines: 1, softWrap: false, style: AppText.heading(17, color: locked ? AppColors.inkSoft : AppColors.ink)),
            ],
          ),
        ),
      ),
    );
  }
}
