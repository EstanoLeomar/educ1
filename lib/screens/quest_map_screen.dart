import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/quest_data.dart';
import '../providers/app_provider.dart';
import '../utils/app_theme.dart';
import '../widgets/quest_card.dart';
import 'student_dashboard.dart';

/// Home tab: header (avatar, XP, badges) + illustrated "My Quest Map".
class QuestMapView extends StatelessWidget {
  const QuestMapView({super.key});

  static const positions = [
    Offset(0.26, 0.06),
    Offset(0.74, 0.13),
    Offset(0.26, 0.28),
    Offset(0.74, 0.40),
    Offset(0.26, 0.54),
    Offset(0.74, 0.66),
    Offset(0.28, 0.80),
    Offset(0.72, 0.93),
  ];

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppProvider>();
    final user = app.user!;
    final p = app.progress!;
    final current = p.currentWeek;
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.fromLTRB(12, 10, 12, 0),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.parchment,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: AppColors.parchmentDark, width: 3),
            boxShadow: const [BoxShadow(color: Color(0x44000000), blurRadius: 6, offset: Offset(0, 3))],
          ),
          child: Row(
            children: [
              Container(
                width: 56,
                height: 56,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.purple, width: 3),
                ),
                child: Text(user.avatar, style: const TextStyle(fontSize: 30)),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Hello, Learner!', style: AppText.heading(19)),
                    Text(user.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: AppText.body(14, weight: FontWeight.w800)),
                    Text(user.grade, style: AppText.body(12, color: AppColors.inkSoft)),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _pill('XP', '${p.totalXp}', AppColors.yellow, AppColors.woodDark),
                  const SizedBox(height: 4),
                  _pill('⭐ Badges', '${p.badgeCount}', AppColors.purple, Colors.white),
                ],
              ),
            ],
          ),
        ),
        Container(
          margin: const EdgeInsets.only(top: 8),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.parchment,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.woodLight, width: 2.5),
          ),
          child: Text('📖 My Quest Map', style: AppText.heading(20)),
        ),
        Expanded(
          child: LayoutBuilder(
            builder: (ctx, cons) {
              final w = cons.maxWidth;
              const h = 820.0;
              final nodeW = (w * 0.30).clamp(76.0, 112.0).toDouble();
              final pts = [
                for (final o in positions)
                  Offset((o.dx * w).clamp(nodeW / 2 + 8, w - nodeW / 2 - 8).toDouble(), o.dy * h + 20)
              ];
              return SingleChildScrollView(
                child: SizedBox(
                  width: w,
                  height: h + 60,
                  child: Stack(
                    children: [
                      Positioned.fill(child: CustomPaint(painter: _PathPainter(pts, current - 1))),
                      for (var i = 0; i < allQuests.length; i++)
                        Positioned(
                          left: pts[i].dx - nodeW / 2,
                          top: pts[i].dy - 22,
                          child: QuestNode(
                            width: nodeW,
                            week: allQuests[i].week,
                            state: p.peek(allQuests[i].week)?.passed == true
                                ? QuestState.completed
                                : (allQuests[i].week == current ? QuestState.current : QuestState.locked),
                            onTap: () => openQuest(context, allQuests[i]),
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _pill(String label, String value, Color bg, Color fg) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.woodDark, width: 2),
        ),
        child: Text('$label  $value', style: AppText.heading(14, color: fg)),
      );
}

class _PathPainter extends CustomPainter {
  final List<Offset> pts;
  final int done; // number of completed quests (segments leaving them are green)
  _PathPainter(this.pts, this.done);

  @override
  void paint(Canvas canvas, Size size) {
    for (var i = 0; i < pts.length - 1; i++) {
      final a = pts[i], b = pts[i + 1];
      final mid = (a.dy + b.dy) / 2;
      final path = Path()
        ..moveTo(a.dx, a.dy)
        ..cubicTo(a.dx, mid, b.dx, mid, b.dx, b.dy);
      canvas.drawPath(
        path,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 16
          ..strokeCap = StrokeCap.round
          ..color = const Color(0xAAF0DDA8),
      );
      final dot = Paint()..color = i < done ? AppColors.green : AppColors.wood;
      for (final m in path.computeMetrics()) {
        var d = 0.0;
        while (d < m.length) {
          final t = m.getTangentForOffset(d);
          if (t != null) canvas.drawCircle(t.position, 3.2, dot);
          d += 14;
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant _PathPainter old) => old.done != done || old.pts.length != pts.length;
}
