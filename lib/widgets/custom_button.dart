import 'package:flutter/material.dart';

import '../utils/app_theme.dart';

enum BtnKind { purple, yellow, orange, green, blue, light, red }

class _BtnColors {
  final Color top, bottom, border, text;
  const _BtnColors(this.top, this.bottom, this.border, this.text);
}

class RoundedButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final VoidCallback? onPressed;
  final BtnKind kind;
  final bool expand;
  final double fontSize;

  const RoundedButton({
    super.key,
    required this.label,
    this.icon,
    this.onPressed,
    this.kind = BtnKind.purple,
    this.expand = true,
    this.fontSize = 18,
  });

  _BtnColors _colors() {
    switch (kind) {
      case BtnKind.purple:
        return const _BtnColors(AppColors.purpleLight, AppColors.purple, AppColors.purpleDark, Colors.white);
      case BtnKind.yellow:
        return const _BtnColors(Color(0xFFFFDD55), AppColors.yellow, AppColors.yellowDark, AppColors.woodDark);
      case BtnKind.orange:
        return const _BtnColors(Color(0xFFFFAA4D), AppColors.orange, AppColors.orangeDark, Colors.white);
      case BtnKind.green:
        return const _BtnColors(Color(0xFF63CC6D), AppColors.green, AppColors.greenDark, Colors.white);
      case BtnKind.blue:
        return const _BtnColors(Color(0xFF5BB8F5), AppColors.blue, AppColors.blueDark, Colors.white);
      case BtnKind.red:
        return const _BtnColors(Color(0xFFFF7A6E), AppColors.red, AppColors.redDark, Colors.white);
      case BtnKind.light:
        return const _BtnColors(Color(0xFFFFF8E4), Color(0xFFFBEBC0), AppColors.woodLight, AppColors.woodDark);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = _colors();
    final enabled = onPressed != null;
    final text = Text(
      label,
      textAlign: TextAlign.center,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: AppText.heading(fontSize, color: c.text),
    );
    final row = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) ...[
          Icon(icon, color: c.text, size: fontSize + 4),
          const SizedBox(width: 8),
        ],
        if (expand) Flexible(child: text) else text,
      ],
    );
    final btn = Opacity(
      opacity: enabled ? 1 : 0.45,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [c.top, c.bottom]),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: c.border, width: 2),
          boxShadow: [BoxShadow(color: c.border.withAlpha(170), offset: const Offset(0, 4))],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(28),
            onTap: onPressed,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 18, vertical: fontSize > 16 ? 12 : 8),
              child: row,
            ),
          ),
        ),
      ),
    );
    return expand ? SizedBox(width: double.infinity, child: btn) : btn;
  }
}
