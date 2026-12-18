import 'package:flutter/material.dart';

import '../utils/app_theme.dart';

/// Cream parchment content panel used on every screen.
class ParchmentPanel extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final EdgeInsets margin;
  final Color? color;
  const ParchmentPanel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(14),
    this.margin = const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      padding: padding,
      decoration: BoxDecoration(
        color: color ?? AppColors.parchment,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.parchmentDark, width: 3),
        boxShadow: const [BoxShadow(color: Color(0x44000000), blurRadius: 8, offset: Offset(0, 3))],
      ),
      child: child,
    );
  }
}

/// Small titled card (e.g. one "Story Details" entry).
class StoryCard extends StatelessWidget {
  final String emoji;
  final String title;
  final String body;
  final Color tint;
  const StoryCard({super.key, required this.emoji, required this.title, required this.body, this.tint = const Color(0xFFEAF6FF)});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: tint,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0x33000000)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 26)),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppText.heading(17)),
                Text(body, style: AppText.body(14)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
