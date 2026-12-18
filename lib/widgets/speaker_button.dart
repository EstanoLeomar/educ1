import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../services/tts_service.dart';
import '../utils/app_theme.dart';

/// Reads [text] aloud with the device's text-to-speech. Tap again to stop.
class SpeakerButton extends StatelessWidget {
  final String id;
  final String text;
  final double size;
  const SpeakerButton({super.key, required this.id, required this.text, this.size = 44});

  @override
  Widget build(BuildContext context) {
    final tts = context.watch<TtsService>();
    final active = tts.isActive(id);
    return Tooltip(
      message: active ? 'Stop reading' : 'Listen',
      child: GestureDetector(
        onTap: () {
          if (active) {
            tts.stop();
          } else {
            tts.speakText(id, text);
          }
        },
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: active ? AppColors.orange : AppColors.blue,
            border: Border.all(color: active ? AppColors.orangeDark : AppColors.blueDark, width: 2.5),
            boxShadow: const [BoxShadow(color: Color(0x55000000), offset: Offset(0, 2), blurRadius: 3)],
          ),
          child: Icon(active ? Icons.stop_rounded : Icons.volume_up_rounded, color: Colors.white, size: size * 0.58),
        ),
      ),
    );
  }
}
