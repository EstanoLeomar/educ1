import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Illustrated nature scene (sky, mountains, hills, river, trees, flowers) drawn in code.
class NatureBackground extends StatelessWidget {
  final Widget child;
  final int seed;
  final bool mountains;
  const NatureBackground({super.key, required this.child, this.seed = 1, this.mountains = true});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        CustomPaint(painter: NaturePainter(seed, mountains)),
        child,
      ],
    );
  }
}

class NaturePainter extends CustomPainter {
  final int seed;
  final bool mountains;
  NaturePainter(this.seed, this.mountains);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    final rect = Offset.zero & size;
    canvas.drawRect(
      rect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF86D3F5), Color(0xFFD3F0FF), Color(0xFFB9E59A)],
          stops: [0, 0.45, 0.8],
        ).createShader(rect),
    );
    canvas.drawCircle(Offset(w * 0.82, h * 0.08), 44, Paint()..color = const Color(0x55FFF3A0));
    canvas.drawCircle(Offset(w * 0.82, h * 0.08), 26, Paint()..color = const Color(0xFFFFE066));
    _cloud(canvas, Offset(w * 0.18, h * 0.07), 1.0);
    _cloud(canvas, Offset(w * 0.55, h * 0.13), 0.7);

    if (mountains) {
      _mountain(canvas, Offset(w * 0.28, h * 0.38), w * 0.7, h * 0.2, const Color(0xFF6FA8B9));
      _mountain(canvas, Offset(w * 0.75, h * 0.40), w * 0.8, h * 0.25, const Color(0xFF5E9BAA));
    }
    _hill(canvas, size, h * 0.40, 0.10, const Color(0xFF93D072), 1.3);
    _hill(canvas, size, h * 0.55, 0.12, const Color(0xFF72BF58), 2.1);
    _hill(canvas, size, h * 0.72, 0.10, const Color(0xFF52AA46), 0.7);

    // river
    final river = Path()
      ..moveTo(w * 1.05, h * 0.50)
      ..cubicTo(w * 0.8, h * 0.62, w * 0.9, h * 0.78, w * 0.55, h * 0.88)
      ..cubicTo(w * 0.35, h * 0.94, w * 0.2, h * 0.98, w * 0.1, h * 1.05);
    canvas.drawPath(
        river,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 22
          ..strokeCap = StrokeCap.round
          ..color = const Color(0xFF5DB7F2));

    final rnd = math.Random(seed);
    for (var i = 0; i < 9; i++) {
      final left = i.isEven;
      final x = left ? rnd.nextDouble() * w * 0.16 : w - rnd.nextDouble() * w * 0.16;
      final y = h * (0.45 + 0.5 * rnd.nextDouble());
      _tree(canvas, Offset(x, y), 0.8 + rnd.nextDouble() * 0.7);
    }
    const colors = [Color(0xFFFF6B8B), Color(0xFFFFD84D), Color(0xFFFFFFFF), Color(0xFFB57BFF)];
    for (var i = 0; i < 46; i++) {
      final p = Offset(rnd.nextDouble() * w, h * (0.62 + 0.36 * rnd.nextDouble()));
      canvas.drawCircle(p, 2.6, Paint()..color = colors[i % colors.length]);
    }
  }

  void _cloud(Canvas c, Offset o, double s) {
    final p = Paint()..color = const Color(0xCCFFFFFF);
    c.drawCircle(o, 16 * s, p);
    c.drawCircle(o + Offset(18 * s, 4 * s), 20 * s, p);
    c.drawCircle(o + Offset(38 * s, 6 * s), 14 * s, p);
    c.drawRect(Rect.fromLTWH(o.dx - 14 * s, o.dy + 6 * s, 66 * s, 14 * s), p);
  }

  void _mountain(Canvas c, Offset base, double width, double height, Color col) {
    final path = Path()
      ..moveTo(base.dx - width / 2, base.dy + height)
      ..lineTo(base.dx, base.dy)
      ..lineTo(base.dx + width / 2, base.dy + height)
      ..close();
    c.drawPath(path, Paint()..color = col);
    final snow = Path()
      ..moveTo(base.dx, base.dy)
      ..lineTo(base.dx - width * 0.09, base.dy + height * 0.22)
      ..lineTo(base.dx - width * 0.02, base.dy + height * 0.18)
      ..lineTo(base.dx + width * 0.03, base.dy + height * 0.25)
      ..lineTo(base.dx + width * 0.09, base.dy + height * 0.22)
      ..close();
    c.drawPath(snow, Paint()..color = Colors.white);
  }

  void _hill(Canvas c, Size s, double y, double amp, Color col, double phase) {
    final p = Path()..moveTo(0, s.height)..lineTo(0, y);
    for (double x = 0; x <= s.width; x += 8) {
      p.lineTo(x, y + math.sin(x / s.width * math.pi * 2 + phase) * s.height * amp * 0.5);
    }
    p..lineTo(s.width, s.height)..close();
    c.drawPath(p, Paint()..color = col);
  }

  void _tree(Canvas c, Offset base, double s) {
    c.drawRect(Rect.fromLTWH(base.dx - 4 * s, base.dy - 26 * s, 8 * s, 28 * s),
        Paint()..color = const Color(0xFF8B5A2B));
    final leaf = Paint()..color = const Color(0xFF2F9E44);
    c.drawCircle(base + Offset(0, -44 * s), 22 * s, leaf);
    c.drawCircle(base + Offset(-15 * s, -32 * s), 16 * s, leaf);
    c.drawCircle(base + Offset(15 * s, -32 * s), 16 * s, leaf);
  }

  @override
  bool shouldRepaint(covariant NaturePainter old) => old.seed != seed || old.mountains != mountains;
}
