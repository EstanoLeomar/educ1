import 'package:flutter/material.dart';

import '../models/quest_model.dart';
import '../utils/app_theme.dart';
import 'speaker_button.dart';

/// "Reread Story" bottom sheet used during EXPLORE and SIMULATE.
void showRereadSheet(BuildContext context, Quest quest) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.parchment,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
    builder: (ctx) => DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.8,
      maxChildSize: 0.95,
      builder: (ctx, scroll) => ListView(
        controller: scroll,
        padding: const EdgeInsets.all(16),
        children: [
          Text(quest.story.title, style: AppText.heading(22), textAlign: TextAlign.center),
          if (quest.story.draftNotice != null)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text('Draft story — teacher review needed.', style: AppText.body(12, color: AppColors.orangeDark), textAlign: TextAlign.center),
            ),
          const SizedBox(height: 8),
          for (var i = 0; i < quest.story.paragraphs.length; i++)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SpeakerButton(id: 'reread-${quest.week}-$i', text: quest.story.paragraphs[i], size: 36),
                  const SizedBox(width: 10),
                  Expanded(child: Text(quest.story.paragraphs[i], style: AppText.body(15))),
                ],
              ),
            ),
        ],
      ),
    ),
  );
}
