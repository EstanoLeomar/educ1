import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../data/assessment_data.dart';
import '../data/quest_data.dart';
import '../models/progress_model.dart';
import '../models/quest_model.dart';
import '../models/user_model.dart';
import '../providers/app_provider.dart';
import '../services/badge_service.dart';
import '../utils/app_constants.dart';
import '../utils/app_theme.dart';
import '../utils/text_utils.dart';
import '../widgets/adventure_banner.dart';
import '../widgets/custom_button.dart';
import '../widgets/progress_bar.dart';
import '../widgets/screen_scaffold.dart';
import '../widgets/story_card.dart';
import 'progress_screen.dart' show formatDate;
import 'splash_screen.dart';

// ───────────── helpers (class-level analytics) ─────────────

bool _needsPractice(StudentProgress p) =>
    p.quests.values.any((q) => q.attempts.isNotEmpty && !q.passed);

double _avgBestAccuracy(Iterable<StudentProgress> ps) {
  var sum = 0.0;
  var n = 0;
  for (final p in ps) {
    for (final q in p.quests.values) {
      if (q.attempts.isNotEmpty) {
        sum += q.bestAccuracy;
        n++;
      }
    }
  }
  return n == 0 ? -1 : sum / n;
}

String _status(StudentProgress p, int week) {
  final q = p.peek(week);
  if (q?.passed ?? false) return 'Mastered';
  if (!p.isUnlocked(week)) return 'Locked';
  if (q != null && q.attempts.isNotEmpty) return 'Needs practice';
  if (q != null && q.stage != 'intro') return 'In progress';
  return 'Not started';
}

double _stepAccuracy(QuestProgress? q, String stage) {
  if (q == null) return -1;
  final latest = <int, StepRecord>{};
  for (final r in q.steps) {
    if (r.stage == stage) latest[r.step] = r;
  }
  if (latest.isEmpty) return -1;
  var sum = 0.0;
  for (final r in latest.values) {
    sum += r.total == 0 ? 0 : r.correct * 100 / r.total;
  }
  return sum / latest.length;
}

String _pctOrDash(double v) => v < 0 ? '—' : percentText(v);

String individualReport(AppUser u, StudentProgress p) {
  final b = StringBuffer()
    ..writeln('READQUEST — INDIVIDUAL PROGRESS REPORT')
    ..writeln('Learner: ${u.name}  •  ${u.grade}')
    ..writeln('Total XP: ${p.totalXp}  •  Badges: ${p.badgeCount}  •  Quests mastered: ${p.completedCount}/${AppConstants.totalQuests}')
    ..writeln('');
  for (final q in allQuests) {
    final qp = p.peek(q.week);
    b.writeln('Week ${q.week} — ${q.topic}: ${_status(p, q.week)}');
    if (qp != null && qp.attempts.isNotEmpty) {
      b.writeln('   Attempts: ${qp.attempts.length}  •  Best: ${qp.bestAttempt!.score}/${qp.bestAttempt!.total} (${percentText(qp.bestAccuracy)})  •  XP: ${qp.xpAwarded}');
    }
    final ex = _stepAccuracy(qp, 'explore');
    final si = _stepAccuracy(qp, 'simulate');
    if (ex >= 0 || si >= 0) b.writeln('   Explore accuracy: ${_pctOrDash(ex)}  •  Simulate accuracy: ${_pctOrDash(si)}');
  }
  final needs = [for (final q in allQuests) if ((p.peek(q.week)?.attempts.isNotEmpty ?? false) && !(p.peek(q.week)?.passed ?? false)) q];
  b.writeln('');
  b.writeln(needs.isEmpty
      ? 'Skills needing practice: none identified yet.'
      : 'Skills needing practice: ${needs.map((q) => 'Week ${q.week} (${q.topic})').join('; ')}.');
  return b.toString();
}

String classSummary(List<AppUser> students, Map<String, StudentProgress> prog) {
  final ps = prog.values.toList();
  final avg = _avgBestAccuracy(ps);
  final b = StringBuffer()
    ..writeln('READQUEST — CLASS PERFORMANCE SUMMARY')
    ..writeln('Registered students: ${students.length}')
    ..writeln('Completed quests (all students): ${ps.fold<int>(0, (a, p) => a + p.completedCount)}')
    ..writeln('Average best assessment accuracy: ${_pctOrDash(avg)}')
    ..writeln('Students needing additional practice: ${students.where((s) => _needsPractice(prog[s.id] ?? StudentProgress(s.id))).length}')
    ..writeln('');
  for (final s in students) {
    final p = prog[s.id] ?? StudentProgress(s.id);
    b.writeln('${s.name}: ${p.completedCount}/${AppConstants.totalQuests} quests, ${p.totalXp} XP, ${p.badgeCount} badges${_needsPractice(p) ? '  ⚠ needs practice' : ''}');
  }
  return b.toString();
}

// ───────────── main screen ─────────────

class TeacherDashboard extends StatefulWidget {
  const TeacherDashboard({super.key});

  @override
  State<TeacherDashboard> createState() => _TeacherDashboardState();
}

class _TeacherDashboardState extends State<TeacherDashboard> {
  int tab = 0;
  static const tabs = ['Overview', 'Students', 'Competencies', 'Reports', 'Review'];

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppProvider>();
    if (!app.isTeacher) {
      return const Scaffold(body: Center(child: Text('Teacher access only.')));
    }
    final students = app.auth.students;
    final prog = app.classProgress;
    Widget content;
    switch (tab) {
      case 0:
        content = _Overview(students: students, prog: prog);
        break;
      case 1:
        content = _Students(students: students, prog: prog);
        break;
      case 2:
        content = _Competencies(students: students, prog: prog);
        break;
      case 3:
        content = _Reports(students: students, prog: prog);
        break;
      default:
        content = _Review(students: students, prog: prog);
    }
    return ScreenScaffold(
      wide: true,
      seed: 5,
      mountains: false,
      body: Column(
        children: [
          AdventureBanner(
            title: 'Teacher Dashboard',
            trailing: RoundedButton(
              label: 'Log out',
              icon: Icons.logout_rounded,
              kind: BtnKind.orange,
              expand: false,
              fontSize: 13,
              onPressed: () {
                context.read<AppProvider>().logout();
                Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute<void>(builder: (_) => const SplashScreen()), (r) => false);
              },
            ),
          ),
          SizedBox(
            height: 46,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              children: [
                for (var i = 0; i < tabs.length; i++)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                    child: RoundedButton(
                      label: tabs[i],
                      kind: i == tab ? BtnKind.purple : BtnKind.light,
                      expand: false,
                      fontSize: 14,
                      onPressed: () {
                        context.read<AppProvider>().refreshClass();
                        setState(() => tab = i);
                      },
                    ),
                  ),
              ],
            ),
          ),
          Expanded(child: content),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final String? note;
  final Widget child;
  const _Section({required this.title, required this.child, this.note});

  @override
  Widget build(BuildContext context) => ParchmentPanel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: AppText.heading(19)),
            if (note != null) Text(note!, style: AppText.body(12, color: AppColors.inkSoft)),
            const SizedBox(height: 8),
            child,
          ],
        ),
      );
}

Widget _statCard(String label, String value, Color color) => Container(
      width: 150,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: color, width: 2.5)),
      child: Column(
        children: [
          Text(value, style: AppText.heading(28, color: color)),
          Text(label, textAlign: TextAlign.center, style: AppText.body(12, weight: FontWeight.w800)),
        ],
      ),
    );

// ───────────── Overview ─────────────

class _Overview extends StatelessWidget {
  final List<AppUser> students;
  final Map<String, StudentProgress> prog;
  const _Overview({required this.students, required this.prog});

  @override
  Widget build(BuildContext context) {
    final ps = students.map((s) => prog[s.id] ?? StudentProgress(s.id)).toList();
    final completed = ps.fold<int>(0, (a, p) => a + p.completedCount);
    final avg = _avgBestAccuracy(ps);
    final needs = [for (final s in students) if (_needsPractice(prog[s.id] ?? StudentProgress(s.id))) s];
    return ListView(
      padding: const EdgeInsets.only(bottom: 20),
      children: [
        ParchmentPanel(
          child: Wrap(
            alignment: WrapAlignment.center,
            spacing: 10,
            runSpacing: 10,
            children: [
              _statCard('Registered students', '${students.length}', AppColors.purple),
              _statCard('Completed quests', '$completed', AppColors.green),
              _statCard('Average assessment score', _pctOrDash(avg), AppColors.blue),
              _statCard('Need additional practice', '${needs.length}', AppColors.orange),
            ],
          ),
        ),
        _Section(
          title: 'Students needing additional practice',
          note: 'A learner is listed when they attempted a weekly challenge but have not reached 80% yet.',
          child: needs.isEmpty
              ? Text('No one is flagged right now.', style: AppText.body(14))
              : Column(
                  children: [
                    for (final s in needs)
                      Builder(builder: (ctx) {
                        final p = prog[s.id]!;
                        final weeks = [for (final q in p.quests.values) if (q.attempts.isNotEmpty && !q.passed) 'Week ${q.week}: best ${percentText(q.bestAccuracy)} in ${q.attempts.length} attempt(s)'];
                        return ListTile(
                          dense: true,
                          leading: Text(s.avatar, style: const TextStyle(fontSize: 26)),
                          title: Text(s.name, style: AppText.body(15, weight: FontWeight.w800)),
                          subtitle: Text(weeks.join('  •  '), style: AppText.body(12)),
                          onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => StudentDetailScreen(student: s))),
                        );
                      }),
                  ],
                ),
        ),
        _Section(
          title: 'Quest completion by week',
          child: Column(
            children: [
              for (final q in allQuests)
                Builder(builder: (ctx) {
                  final done = ps.where((p) => p.peek(q.week)?.passed ?? false).length;
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 3),
                    child: Row(
                      children: [
                        SizedBox(width: 70, child: Text('Week ${q.week}', style: AppText.body(13, weight: FontWeight.w800))),
                        Expanded(child: AppProgressBar(value: students.isEmpty ? 0 : done / students.length, color: AppColors.green)),
                        const SizedBox(width: 8),
                        Text('$done/${students.length}', style: AppText.body(12)),
                      ],
                    ),
                  );
                }),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text('Students appear here after they log in on this device. See README for the shared-database note.', style: AppText.body(11, color: AppColors.inkSoft)),
        ),
      ],
    );
  }
}

// ───────────── Students ─────────────

class _Students extends StatefulWidget {
  final List<AppUser> students;
  final Map<String, StudentProgress> prog;
  const _Students({required this.students, required this.prog});

  @override
  State<_Students> createState() => _StudentsState();
}

class _StudentsState extends State<_Students> {
  String query = '';

  @override
  Widget build(BuildContext context) {
    final list = widget.students.where((s) => query.isEmpty || s.name.toLowerCase().contains(query.toLowerCase())).toList();
    return ListView(
      padding: const EdgeInsets.only(bottom: 20),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 6, 12, 4),
          child: TextField(
            onChanged: (v) => setState(() => query = v),
            decoration: InputDecoration(
              hintText: 'Search students by name',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: IconButton(
                tooltip: 'Refresh student list',
                icon: const Icon(Icons.refresh_rounded),
                onPressed: () => context.read<AppProvider>().refreshClass(),
              ),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Text('${widget.students.length} student(s) have logged in on this device. The list updates automatically when a new student logs in.', style: AppText.body(12, color: AppColors.inkSoft)),
        ),
        for (final s in list)
          Builder(builder: (ctx) {
            final p = widget.prog[s.id] ?? StudentProgress(s.id);
            return ParchmentPanel(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              padding: const EdgeInsets.all(8),
              child: ListTile(
                leading: Text(s.avatar, style: const TextStyle(fontSize: 30)),
                title: Text(s.name, style: AppText.heading(17)),
                subtitle: Text('${p.completedCount}/${AppConstants.totalQuests} quests • ${p.totalXp} XP • ${p.badgeCount} badges${s.lastLogin == null ? '' : '\nLast login: ${formatDate(s.lastLogin!)}'}', style: AppText.body(12)),
                trailing: _needsPractice(p) ? const Icon(Icons.warning_amber_rounded, color: AppColors.orange) : const Icon(Icons.chevron_right_rounded),
                onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => StudentDetailScreen(student: s))),
              ),
            );
          }),
        if (list.isEmpty) Padding(padding: const EdgeInsets.all(20), child: Center(child: Text(widget.students.isEmpty ? 'No student has logged in yet.' : 'No students match your search.', style: AppText.body(14)))),
      ],
    );
  }
}

/// Teacher view of one learner (the student app never exposes other learners' records).
class StudentDetailScreen extends StatelessWidget {
  final AppUser student;
  const StudentDetailScreen({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppProvider>();
    if (!app.isTeacher) return const Scaffold(body: Center(child: Text('Teacher access only.')));
    final p = app.classProgress[student.id] ?? StudentProgress(student.id);
    return ScreenScaffold(
      wide: true,
      seed: 6,
      mountains: false,
      body: Column(
        children: [
          AdventureBanner(title: student.name, onBack: () => Navigator.of(context).pop()),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(bottom: 20),
              children: [
                ParchmentPanel(
                  child: Row(
                    children: [
                      Text(student.avatar, style: const TextStyle(fontSize: 42)),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('${student.grade}${student.lastLogin == null ? '' : ' • Last login: ${formatDate(student.lastLogin!)}'}', style: AppText.body(13)),
                            Text('${p.totalXp} XP • ${p.badgeCount} badges • ${p.completedCount}/${AppConstants.totalQuests} quests mastered • ${p.totalAttempts} challenge attempts', style: AppText.body(13, weight: FontWeight.w800)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                _Section(
                  title: 'Learning progress, Weeks 1–8',
                  child: Column(
                    children: [
                      for (final q in allQuests)
                        Builder(builder: (ctx) {
                          final qp = p.peek(q.week);
                          final st = _status(p, q.week);
                          return Container(
                            margin: const EdgeInsets.symmetric(vertical: 4),
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: st == 'Mastered' ? AppColors.green : (st == 'Needs practice' ? AppColors.orange : AppColors.parchmentDark), width: 2)),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Week ${q.week} — ${q.topic}  ·  $st', style: AppText.body(14, weight: FontWeight.w800)),
                                if (qp != null && qp.attempts.isNotEmpty)
                                  Text(
                                    'Attempts: ${qp.attempts.length} • Best: ${qp.bestAttempt!.score}/${qp.bestAttempt!.total} (${percentText(qp.bestAccuracy)}) • XP: ${qp.xpAwarded}${qp.passed ? ' • Badge: ${BadgeService.forWeek(q.week).name}' : ''}',
                                    style: AppText.body(12),
                                  ),
                                Text('Explore accuracy: ${_pctOrDash(_stepAccuracy(qp, 'explore'))} • Simulate accuracy: ${_pctOrDash(_stepAccuracy(qp, 'simulate'))} • Story paragraphs opened: ${qp?.openedParagraphs.length ?? 0}/${q.story.paragraphs.length}', style: AppText.body(11, color: AppColors.inkSoft)),
                              ],
                            ),
                          );
                        }),
                    ],
                  ),
                ),
                _Section(
                  title: 'Written responses',
                  child: _responseList([student], app.classProgress),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Widget _responseList(List<AppUser> students, Map<String, StudentProgress> prog) {
  final rows = <Widget>[];
  for (final s in students) {
    final p = prog[s.id];
    if (p == null) continue;
    for (final q in p.quests.values) {
      final keys = q.responses.keys.toList()..sort();
      for (final k in keys) {
        final r = q.responses[k]!;
        rows.add(Container(
          width: double.infinity,
          margin: const EdgeInsets.symmetric(vertical: 4),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.woodLight, width: 1.5)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('${s.name} • Week ${q.week} • ${formatDate(r.time)}', style: AppText.body(11, color: AppColors.inkSoft, weight: FontWeight.w800)),
              Text(r.prompt, style: AppText.body(13, weight: FontWeight.w800)),
              Text(r.text, style: AppText.body(14)),
            ],
          ),
        ));
      }
    }
  }
  if (rows.isEmpty) return Text('No written responses yet.', style: AppText.body(13, color: AppColors.inkSoft));
  return Column(children: rows);
}

// ───────────── Competencies ─────────────

class _Competencies extends StatelessWidget {
  final List<AppUser> students;
  final Map<String, StudentProgress> prog;
  const _Competencies({required this.students, required this.prog});

  @override
  Widget build(BuildContext context) {
    final ps = students.map((s) => prog[s.id] ?? StudentProgress(s.id)).toList();
    final asked = <int, int>{};
    final missed = <int, int>{};
    final weekOf = <int, int>{};
    for (final p in ps) {
      for (final q in p.quests.values) {
        for (final a in q.attempts) {
          for (var i = 0; i < a.questionNumbers.length && i < a.correct.length; i++) {
            final n = a.questionNumbers[i];
            asked[n] = (asked[n] ?? 0) + 1;
            weekOf[n] = q.week;
            if (!a.correct[i]) missed[n] = (missed[n] ?? 0) + 1;
          }
        }
      }
    }
    final commonly = missed.keys.toList()
      ..sort((a, b) {
        final ra = missed[a]! / asked[a]!;
        final rb = missed[b]! / asked[b]!;
        final c = rb.compareTo(ra);
        return c != 0 ? c : missed[b]!.compareTo(missed[a]!);
      });
    return ListView(
      padding: const EdgeInsets.only(bottom: 20),
      children: [
        _Section(
          title: 'Performance by learning competency chunk',
          note: 'Correct and incorrect responses are counted over every weekly challenge attempt by every learner.',
          child: Column(
            children: [
              for (final q in allQuests)
                Builder(builder: (ctx) {
                  var c = 0, t = 0, attempts = 0;
                  for (final p in ps) {
                    final qp = p.peek(q.week);
                    if (qp == null) continue;
                    for (final a in qp.attempts) {
                      c += a.score;
                      t += a.total;
                      attempts++;
                    }
                  }
                  final acc = t == 0 ? -1.0 : c * 100 / t;
                  final remediate = acc >= 0 && acc < AppConstants.masteryPercent;
                  return Container(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: remediate ? AppColors.orange : AppColors.parchmentDark, width: 2)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Week ${q.week} — ${q.topic}', style: AppText.body(14, weight: FontWeight.w800)),
                        Text(q.competencyChunk, style: AppText.body(12, color: AppColors.inkSoft)),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Expanded(child: AppProgressBar(value: acc < 0 ? 0 : acc / 100, color: remediate ? AppColors.orange : AppColors.green)),
                            const SizedBox(width: 8),
                            Text(_pctOrDash(acc), style: AppText.body(12, weight: FontWeight.w800)),
                          ],
                        ),
                        Text('Attempts: $attempts • Correct responses: $c • Incorrect responses: ${t - c}${remediate ? '  ⚠ needs remediation' : ''}', style: AppText.body(12)),
                      ],
                    ),
                  );
                }),
            ],
          ),
        ),
        _Section(
          title: 'Commonly missed questions',
          child: commonly.isEmpty
              ? Text('No missed questions recorded yet.', style: AppText.body(13, color: AppColors.inkSoft))
              : Column(
                  children: [
                    for (final n in commonly.take(10))
                      Builder(builder: (ctx) {
                        final qn = questionByNumber(n);
                        return ListTile(
                          dense: true,
                          title: Text('Item $n (Week ${weekOf[n]}): ${qn?.text ?? ''}', style: AppText.body(13, weight: FontWeight.w800)),
                          subtitle: Text('Missed ${missed[n]} of ${asked[n]} responses (${percentText(missed[n]! * 100 / asked[n]!)})', style: AppText.body(12)),
                        );
                      }),
                  ],
                ),
        ),
        _Section(
          title: 'Competencies needing remediation',
          child: Builder(builder: (ctx) {
            final rows = <Widget>[];
            for (final q in allQuests) {
              var c = 0, t = 0;
              for (final p in ps) {
                for (final a in (p.peek(q.week)?.attempts ?? <PlayAttempt>[])) {
                  c += a.score;
                  t += a.total;
                }
              }
              if (t > 0 && c * 100 / t < AppConstants.masteryPercent) {
                rows.add(Text('• Week ${q.week}: ${q.competencyChunk} (${percentText(c * 100 / t)})', style: AppText.body(13)));
              }
            }
            return rows.isEmpty ? Text('None at the moment.', style: AppText.body(13, color: AppColors.inkSoft)) : Column(crossAxisAlignment: CrossAxisAlignment.start, children: rows);
          }),
        ),
      ],
    );
  }
}

// ───────────── Reports ─────────────

class _Reports extends StatefulWidget {
  final List<AppUser> students;
  final Map<String, StudentProgress> prog;
  const _Reports({required this.students, required this.prog});

  @override
  State<_Reports> createState() => _ReportsState();
}

class _ReportsState extends State<_Reports> {
  String? selectedId;
  String? text;

  Future<void> _copy() async {
    if (text == null) return;
    await Clipboard.setData(ClipboardData(text: text!));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Report copied to the clipboard.')));
  }

  @override
  Widget build(BuildContext context) {
    final students = widget.students;
    final prog = widget.prog;
    return ListView(
      padding: const EdgeInsets.only(bottom: 20),
      children: [
        _Section(
          title: 'Generate a report',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DropdownButton<String>(
                isExpanded: true,
                value: selectedId,
                hint: const Text('Choose a student for an individual report'),
                items: [for (final s in students) DropdownMenuItem(value: s.id, child: Text(s.name))],
                onChanged: (v) => setState(() => selectedId = v),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  RoundedButton(
                    label: 'Individual report',
                    expand: false,
                    fontSize: 14,
                    onPressed: selectedId == null
                        ? null
                        : () {
                            final u = students.firstWhere((s) => s.id == selectedId);
                            setState(() => text = individualReport(u, prog[u.id] ?? StudentProgress(u.id)));
                          },
                  ),
                  RoundedButton(label: 'Class summary', kind: BtnKind.blue, expand: false, fontSize: 14, onPressed: () => setState(() => text = classSummary(students, prog))),
                ],
              ),
              if (text != null) ...[
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.woodLight, width: 2)),
                  child: SelectableText(text!, style: AppText.body(12)),
                ),
                const SizedBox(height: 8),
                RoundedButton(label: 'Copy report', icon: Icons.copy_rounded, kind: BtnKind.green, expand: false, fontSize: 14, onPressed: _copy),
              ],
            ],
          ),
        ),
        _Section(
          title: 'Weekly assessment results',
          child: Column(
            children: [
              Row(children: [
                Expanded(flex: 3, child: Text('Week', style: AppText.body(12, weight: FontWeight.w900))),
                Expanded(flex: 2, child: Text('Attempted', style: AppText.body(12, weight: FontWeight.w900))),
                Expanded(flex: 2, child: Text('Mastered', style: AppText.body(12, weight: FontWeight.w900))),
                Expanded(flex: 2, child: Text('Avg best', style: AppText.body(12, weight: FontWeight.w900))),
              ]),
              for (final q in allQuests)
                Builder(builder: (ctx) {
                  final qps = [for (final s in students) prog[s.id]?.peek(q.week)];
                  final tried = qps.where((x) => x != null && x.attempts.isNotEmpty).toList();
                  final mastered = qps.where((x) => x != null && x.passed).length;
                  final avg = tried.isEmpty ? -1.0 : tried.fold<double>(0, (a, x) => a + x!.bestAccuracy) / tried.length;
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 3),
                    child: Row(children: [
                      Expanded(flex: 3, child: Text('Week ${q.week}', style: AppText.body(13))),
                      Expanded(flex: 2, child: Text('${tried.length}/${students.length}', style: AppText.body(13))),
                      Expanded(flex: 2, child: Text('$mastered', style: AppText.body(13))),
                      Expanded(flex: 2, child: Text(_pctOrDash(avg), style: AppText.body(13))),
                    ]),
                  );
                }),
            ],
          ),
        ),
        _Section(
          title: 'Pre-assessment and post-assessment comparison',
          child: Text(
            'The pedagogical document asks for a diagnostic assessment before Week 1 and a post-assessment after Week 8, but it does not include the items. '
            'No data can be compared yet. Add the items to lib/data/assessment_data.dart and extend the progress model, then this report can show the change.',
            style: AppText.body(13),
          ),
        ),
        _Section(
          title: 'Curriculum review notes',
          note: 'Gaps and mismatches found between the pedagogical document and the app content. Details are also in CURRICULUM_REVIEW.md.',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final q in allQuests)
                ExpansionTile(
                  tilePadding: EdgeInsets.zero,
                  title: Text('Week ${q.week} — ${q.topic} (${q.reviewFlags.length} notes)', style: AppText.body(14, weight: FontWeight.w800)),
                  children: [
                    for (final f in q.reviewFlags)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Text('• $f', style: AppText.body(12)),
                      ),
                  ],
                ),
            ],
          ),
        ),
      ],
    );
  }
}

// ───────────── Review (written answers + support list) ─────────────

class _Review extends StatelessWidget {
  final List<AppUser> students;
  final Map<String, StudentProgress> prog;
  const _Review({required this.students, required this.prog});

  @override
  Widget build(BuildContext context) {
    final support = <Widget>[];
    for (final s in students) {
      final p = prog[s.id];
      if (p == null) continue;
      for (final q in p.quests.values) {
        if (q.attempts.isEmpty) continue;
        final failedTwice = q.attempts.where((a) => !a.passed).length >= 2 && !q.passed;
        final low = q.bestAccuracy < 60;
        if (failedTwice || low) {
          support.add(ListTile(
            dense: true,
            leading: const Icon(Icons.support_agent_rounded, color: AppColors.orange),
            title: Text('${s.name} — Week ${q.week}', style: AppText.body(14, weight: FontWeight.w800)),
            subtitle: Text('${q.attempts.length} attempt(s), best ${percentText(q.bestAccuracy)}', style: AppText.body(12)),
            onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => StudentDetailScreen(student: s))),
          ));
        }
      }
    }
    return ListView(
      padding: const EdgeInsets.only(bottom: 20),
      children: [
        _Section(
          title: 'Learners who may need additional support',
          note: 'Listed when a weekly best score is below 60% or the learner failed the mastery target twice or more.',
          child: support.isEmpty ? Text('No one is flagged right now.', style: AppText.body(13, color: AppColors.inkSoft)) : Column(children: support),
        ),
        _Section(
          title: 'Written responses and real-life connections',
          note: 'Written answers are saved for your review and are never auto-scored.',
          child: _responseList(students, prog),
        ),
      ],
    );
  }
}
