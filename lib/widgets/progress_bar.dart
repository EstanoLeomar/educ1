import 'package:flutter/material.dart';

import '../utils/app_theme.dart';

class AppProgressBar extends StatelessWidget {
  final double value; // 0..1
  final double height;
  final Color color;
  const AppProgressBar({super.key, required this.value, this.height = 12, this.color = AppColors.purple});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(height),
      child: Container(
        height: height,
        color: const Color(0x22000000),
        alignment: Alignment.centerLeft,
        child: FractionallySizedBox(
          widthFactor: value.clamp(0.0, 1.0),
          child: Container(color: color),
        ),
      ),
    );
  }
}
