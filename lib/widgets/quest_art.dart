import 'package:flutter/material.dart';

import '../models/quest_model.dart';
import '../utils/app_theme.dart';
import 'nature_background.dart';

/// Story illustration for a quest. Week 1 uses the artwork from the design reference;
/// the other weeks use a themed nature scene with large emoji "stickers".
class QuestArt extends StatelessWidget {
  final Quest quest;
  final double height;
  final bool showTitleSign;
  const QuestArt({super.key, required this.quest, this.height = 190, this.showTitleSign = true});

  static const _stickers = {
    1: '👧🌱',
    2: '👧🏞️',
    3: '👧🛒',
    4: '👧🌾',
    5: '🎪☕',
    6: '⛰️🐦',
    7: '🌉🌊',
    8: '🤝📚',
  };

  @override
  Widget build(BuildContext context) {
    Widget art;
    if (quest.week == 1) {
      art = Image.asset(
        'assets/images/jenny_water.png',
        fit: BoxFit.cover,
        width: double.infinity,
        errorBuilder: (_, __, ___) => _scene(),
      );
    } else {
      art = _scene();
    }
    return Container(
      height: height,
      margin: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.woodDark, width: 3),
        boxShadow: const [BoxShadow(color: Color(0x55000000), blurRadius: 6, offset: Offset(0, 3))],
      ),
      child: ClipRRect(borderRadius: BorderRadius.circular(19), child: art),
    );
  }

  Widget _scene() {
    return NatureBackground(
      seed: quest.week + 3,
      child: Stack(
        children: [
          Center(child: Text(_stickers[quest.week] ?? quest.emoji, style: const TextStyle(fontSize: 72))),
          if (showTitleSign)
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                margin: const EdgeInsets.all(10),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.parchment,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.woodDark, width: 2.5),
                ),
                child: Text(quest.storyTitle,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.heading(16, color: const Color(0xFF6B1F1F))),
              ),
            ),
        ],
      ),
    );
  }
}
