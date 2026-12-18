import 'package:flutter/material.dart';

import '../utils/app_theme.dart';

class AppBottomNav extends StatelessWidget {
  final int index;
  final ValueChanged<int> onTap;
  const AppBottomNav({super.key, required this.index, required this.onTap});

  static const items = [
    [Icons.home_rounded, 'Home'],
    [Icons.menu_book_rounded, 'Quests'],
    [Icons.emoji_events_rounded, 'Badges'],
    [Icons.bar_chart_rounded, 'Progress'],
    [Icons.person_rounded, 'Profile'],
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.parchment,
        border: Border(top: BorderSide(color: AppColors.woodLight, width: 3)),
        boxShadow: [BoxShadow(color: Color(0x55000000), blurRadius: 8)],
      ),
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          for (var i = 0; i < items.length; i++)
            Expanded(
              child: InkWell(
                onTap: () => onTap(i),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
                      decoration: BoxDecoration(
                        color: i == index ? AppColors.yellow : Colors.transparent,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(items[i][0] as IconData,
                          size: 26, color: i == index ? AppColors.woodDark : AppColors.wood),
                    ),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(items[i][1] as String,
                        style: AppText.body(11,
                            color: i == index ? AppColors.woodDark : AppColors.inkSoft,
                            weight: FontWeight.w800)),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
