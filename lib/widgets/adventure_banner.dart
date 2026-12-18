import 'package:flutter/material.dart';

import '../utils/app_theme.dart';

/// Wooden title banner with an optional round back button.
class AdventureBanner extends StatelessWidget {
  final String title;
  final VoidCallback? onBack;
  final Widget? trailing;
  const AdventureBanner({super.key, required this.title, this.onBack, this.trailing});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 6),
      child: Row(
        children: [
          if (onBack != null)
            GestureDetector(
              onTap: onBack,
              child: Container(
                width: 40,
                height: 40,
                margin: const EdgeInsets.only(right: 8),
                decoration: BoxDecoration(
                  color: AppColors.yellow,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.woodDark, width: 2.5),
                ),
                child: const Icon(Icons.arrow_back_rounded, color: AppColors.woodDark),
              ),
            ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [AppColors.woodLight, AppColors.wood],
                ),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.woodDark, width: 3),
                boxShadow: const [BoxShadow(color: Color(0x55000000), offset: Offset(0, 3), blurRadius: 4)],
              ),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  title,
                  style: AppText.heading(24, color: Colors.white).copyWith(
                    shadows: const [Shadow(color: Color(0xFF3B2210), offset: Offset(1.5, 1.5))],
                  ),
                ),
              ),
            ),
          ),
          if (trailing != null) ...[const SizedBox(width: 8), trailing!],
        ],
      ),
    );
  }
}
