import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/quest_model.dart';
import '../providers/app_provider.dart';
import '../services/tts_service.dart';
import '../utils/app_theme.dart';
import '../utils/text_utils.dart';
import '../widgets/adventure_banner.dart';
import '../widgets/custom_button.dart';
import '../widgets/progress_bar.dart';
import '../widgets/screen_scaffold.dart';
import '../widgets/speaker_button.dart';
import '../widgets/story_card.dart';
import 'quest_flow.dart';

/// Story reader with working text-to-speech: read a paragraph, READ ALL, pause/resume/stop,
/// speed and voice settings, sentence highlighting, tappable vocabulary, story details and a
/// highlighter. "Viewed" paragraphs are tracked; the app never claims the learner understood them.
class StoryReadingScreen extends StatefulWidget {
  final Quest quest;
  final bool reviewMode; // opened from Results → Review Story
  const StoryReadingScreen({super.key, required this.quest, this.reviewMode = false});

  @override
  State<StoryReadingScreen> createState() => _StoryReadingScreenState();
}

class _StoryReadingScreenState extends State<StoryReadingScreen> {
  int index = 0;
  bool highlightMode = false;
  bool readAll = false;
  final Set<String> highlights = {};
  final List<TapGestureRecognizer> _recs = [];
  late final TtsService _tts;

  Quest get quest => widget.quest;
  List<String> get paras => quest.story.paragraphs;
  String get _prefix => 'story-${quest.week}-';

  @override
  void initState() {
    super.initState();
    _tts = context.read<TtsService>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<AppProvider>().openParagraph(quest.week, 0);
    });
  }

  @override
  void dispose() {
    _tts.stop(notify: false);
    Future.microtask(_tts.refresh);
    for (final r in _recs) {
      r.dispose();
    }
    super.dispose();
  }

  void _playFrom(int i, {required bool all}) {
    setState(() {
      index = i;
      readAll = all;
    });
    context.read<AppProvider>().openParagraph(quest.week, i);
    _tts.speakSentences('$_prefix$i', splitSentences(paras[i]), onFinished: () {
      if (!mounted) return;
      if (readAll && i + 1 < paras.length) {
        _playFrom(i + 1, all: true);
      } else {
        setState(() => readAll = false);
      }
    });
  }

  void _goTo(int i) {
    if (i < 0 || i >= paras.length) return;
    if (_tts.status != TtsStatus.idle && !readAll) _tts.stop();
    setState(() => index = i);
    context.read<AppProvider>().openParagraph(quest.week, i);
  }

  VocabEntry? _vocabFor(String core) {
    for (final v in quest.story.vocab) {
      if (v.matches(core)) return v;
    }
    return null;
  }

  void _showVocab(VocabEntry v) {
    context.read<AppProvider>().viewVocab(quest.week, v.word);
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.parchment,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22), side: const BorderSide(color: AppColors.woodLight, width: 3)),
        title: Row(
          children: [
            Expanded(child: Text(v.word, style: AppText.heading(26, color: AppColors.purple))),
            SpeakerButton(id: 'word:${v.word}', text: v.word, size: 40),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Meaning', style: AppText.heading(15)),
            Text(v.definition, style: AppText.body(15)),
            const SizedBox(height: 10),
            Text('Example', style: AppText.heading(15)),
            Text(v.example, style: AppText.body(15)),
          ],
        ),
        actions: [RoundedButton(label: 'Got it', expand: false, fontSize: 15, onPressed: () => Navigator.of(ctx).pop())],
      ),
    );
  }

  void _showVocabList() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.parchment,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.7,
        builder: (ctx, scroll) => ListView(
          controller: scroll,
          padding: const EdgeInsets.all(16),
          children: [
            Text('Vocabulary', textAlign: TextAlign.center, style: AppText.heading(24)),
            Text('Purple dotted words in the story are tappable.', textAlign: TextAlign.center, style: AppText.body(12, color: AppColors.inkSoft)),
            for (final v in quest.story.vocab)
              Container(
                margin: const EdgeInsets.only(top: 10),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.woodLight, width: 2)),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(v.word, style: AppText.heading(18, color: AppColors.purple)),
                          Text(v.definition, style: AppText.body(14)),
                          Text('Example: ${v.example}', style: AppText.body(13, color: AppColors.inkSoft)),
                        ],
                      ),
                    ),
                    SpeakerButton(id: 'word:${v.word}', text: v.word, size: 38),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _showDetails() {
    final text = quest.story.details.map((d) => '${d.label}. ${d.text}').join(' ');
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.parchment,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.75,
        builder: (ctx, scroll) => ListView(
          controller: scroll,
          padding: const EdgeInsets.all(16),
          children: [
            Row(
              children: [
                Expanded(child: Text('Story Details', style: AppText.heading(24))),
                SpeakerButton(id: 'details-${quest.week}', text: text, size: 40),
              ],
            ),
            for (final d in quest.story.details) StoryCard(emoji: '📌', title: d.label, body: d.text),
            StoryCard(emoji: '💡', title: 'Moral lesson', body: quest.story.moral, tint: const Color(0xFFFFF4C2)),
          ],
        ),
      ),
    );
  }

  void _showSettings() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.parchment,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => _ReadingSettings(tts: _tts),
    );
  }

  List<InlineSpan> _spans(int p, TtsService tts) {
    final sentences = splitSentences(paras[p]);
    final activeHere = tts.activeId == '$_prefix$p' && tts.status != TtsStatus.idle;
    final out = <InlineSpan>[];
    for (var s = 0; s < sentences.length; s++) {
      final key = '$p|$s';
      final speaking = activeHere && tts.currentSentence == s;
      final marked = highlights.contains(key);
      final bg = speaking ? const Color(0xFFFFE066) : (marked ? const Color(0x88FFB74D) : null);
      final sentenceRec = TapGestureRecognizer()
        ..onTap = () {
          if (!highlightMode) return;
          setState(() {
            if (!highlights.add(key)) highlights.remove(key);
          });
        };
      _recs.add(sentenceRec);
      final tokens = RegExp(r'\S+|\s+').allMatches(sentences[s]).map((m) => m.group(0)!).toList();
      final kids = <InlineSpan>[];
      for (final t in tokens) {
        final core = coreWord(t);
        final v = core.isEmpty ? null : _vocabFor(core);
        if (v != null) {
          final rec = TapGestureRecognizer()..onTap = () => _showVocab(v);
          _recs.add(rec);
          kids.add(TextSpan(
            text: t,
            recognizer: rec,
            style: const TextStyle(
              color: AppColors.purple,
              fontWeight: FontWeight.w900,
              decoration: TextDecoration.underline,
              decorationStyle: TextDecorationStyle.dotted,
            ),
          ));
        } else {
          kids.add(TextSpan(text: t, recognizer: sentenceRec));
        }
      }
      out.add(TextSpan(children: kids, style: TextStyle(backgroundColor: bg)));
    }
    return out;
  }

  Widget _railButton(IconData icon, String label, Color color, VoidCallback onTap, {bool active = false}) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Column(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: active ? AppColors.yellow : color,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.woodDark, width: 2),
              ),
              child: Icon(icon, color: Colors.white, size: 24),
            ),
            Text(label, style: AppText.body(10, weight: FontWeight.w800)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tts = context.watch<TtsService>();
    final app = context.watch<AppProvider>();
    final opened = app.questProgress(quest.week)?.openedParagraphs ?? <int>{};
    final storyActive = tts.isActivePrefix(_prefix);
    final thisParaActive = tts.activeId == '$_prefix$index' && tts.status != TtsStatus.idle;
    final paused = tts.status == TtsStatus.paused && storyActive;
    final speaking = tts.status == TtsStatus.speaking && storyActive;
    final last = index == paras.length - 1;
    final allViewed = opened.length >= paras.length;

    for (final r in _recs) {
      r.dispose();
    }
    _recs.clear();

    return ScreenScaffold(
      seed: quest.week + 20,
      body: Column(
        children: [
          AdventureBanner(
            title: 'Read the Story',
            onBack: () => widget.reviewMode ? QuestFlow.exitToDashboard(context) : Navigator.of(context).pop(),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  ParchmentPanel(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(child: Text(quest.story.title, textAlign: TextAlign.center, style: AppText.heading(21, color: const Color(0xFF6B1F1F)))),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            Expanded(child: AppProgressBar(value: opened.length / paras.length, height: 8)),
                            const SizedBox(width: 8),
                            Text('${opened.length}/${paras.length} viewed', style: AppText.body(11, color: AppColors.inkSoft)),
                          ],
                        ),
                        if (quest.story.draftNotice != null)
                          Container(
                            margin: const EdgeInsets.only(top: 8),
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(color: const Color(0xFFFFEBD6), borderRadius: BorderRadius.circular(10), border: Border.all(color: AppColors.orange, width: 2)),
                            child: Text(quest.story.draftNotice!, style: AppText.body(11, color: AppColors.orangeDark, weight: FontWeight.w800)),
                          ),
                        const SizedBox(height: 8),
                        if (quest.week == 1 && index == 2)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(14),
                              child: Image.asset('assets/images/jenny_story.png', height: 110, width: double.infinity, fit: BoxFit.cover, errorBuilder: (_, __, ___) => const SizedBox.shrink()),
                            ),
                          ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              children: [
                                _railButton(Icons.menu_book_rounded, 'Vocabulary', AppColors.purple, _showVocabList),
                                _railButton(Icons.info_rounded, 'Story Details', AppColors.blue, _showDetails),
                                _railButton(Icons.edit_rounded, 'Highlight', AppColors.orange, () => setState(() => highlightMode = !highlightMode), active: highlightMode),
                              ],
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(color: const Color(0xFFFFFBEF), borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.parchmentDark, width: 2)),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(child: Text('Paragraph ${index + 1} of ${paras.length}', style: AppText.body(12, color: AppColors.inkSoft, weight: FontWeight.w800))),
                                        SpeakerButton(id: '$_prefix$index', text: paras[index], size: 40),
                                      ],
                                    ),
                                    const SizedBox(height: 6),
                                    // The speaker above uses the shared button; sentence-highlighting playback
                                    // is started by the Listen controls below.
                                    Text.rich(
                                      TextSpan(style: AppText.body(17, weight: FontWeight.w600), children: _spans(index, tts)),
                                    ),
                                    if (highlightMode)
                                      Padding(
                                        padding: const EdgeInsets.only(top: 8),
                                        child: Text('Highlighter is ON: tap a sentence to mark it.', style: AppText.body(11, color: AppColors.orangeDark, weight: FontWeight.w800)),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  ParchmentPanel(
                    margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('🎧 Listen', style: AppText.heading(16)),
                        Text('Uses your device’s text-to-speech voice.', style: AppText.body(11, color: AppColors.inkSoft)),
                        if (!tts.supported)
                          Text('Text-to-speech is not available on this device or browser.', style: AppText.body(12, color: AppColors.red, weight: FontWeight.w800)),
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            RoundedButton(
                              label: thisParaActive && speaking ? 'Reading…' : 'Read Paragraph',
                              icon: Icons.volume_up_rounded,
                              kind: BtnKind.blue,
                              expand: false,
                              fontSize: 14,
                              onPressed: () => _playFrom(index, all: false),
                            ),
                            RoundedButton(
                              label: 'Read All',
                              icon: Icons.play_circle_fill_rounded,
                              kind: BtnKind.green,
                              expand: false,
                              fontSize: 14,
                              onPressed: () => _playFrom(0, all: true),
                            ),
                            RoundedButton(
                              label: paused ? 'Resume' : 'Pause',
                              icon: paused ? Icons.play_arrow_rounded : Icons.pause_rounded,
                              kind: BtnKind.yellow,
                              expand: false,
                              fontSize: 14,
                              onPressed: (paused || speaking)
                                  ? () {
                                      if (paused) {
                                        tts.resume();
                                      } else {
                                        tts.pause();
                                      }
                                    }
                                  : null,
                            ),
                            RoundedButton(
                              label: 'Stop',
                              icon: Icons.stop_rounded,
                              kind: BtnKind.red,
                              expand: false,
                              fontSize: 14,
                              onPressed: storyActive
                                  ? () {
                                      tts.stop();
                                      setState(() => readAll = false);
                                    }
                                  : null,
                            ),
                            RoundedButton(
                              label: 'Speed & Voice',
                              icon: Icons.tune_rounded,
                              kind: BtnKind.light,
                              expand: false,
                              fontSize: 14,
                              onPressed: _showSettings,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
            decoration: const BoxDecoration(color: AppColors.parchment, border: Border(top: BorderSide(color: AppColors.woodLight, width: 3))),
            child: Row(
              children: [
                RoundedButton(label: 'Read Again', icon: Icons.replay_rounded, kind: BtnKind.light, expand: false, fontSize: 14, onPressed: () => _playFrom(index, all: false)),
                const SizedBox(width: 6),
                IconButton(onPressed: index > 0 ? () => _goTo(index - 1) : null, icon: const Icon(Icons.chevron_left_rounded, size: 32), color: AppColors.purple),
                Expanded(
                  child: last
                      ? RoundedButton(
                          label: widget.reviewMode ? 'Done' : 'Continue to LEARN',
                          kind: BtnKind.purple,
                          fontSize: 14,
                          onPressed: (allViewed || widget.reviewMode)
                              ? () {
                                  _tts.stop();
                                  if (widget.reviewMode) {
                                    QuestFlow.exitToDashboard(context);
                                  } else {
                                    context.read<AppProvider>().markStoryDone(quest.week);
                                    QuestFlow.go(context, quest, 'learn');
                                  }
                                }
                              : null,
                        )
                      : RoundedButton(label: 'Next', icon: Icons.arrow_forward_rounded, kind: BtnKind.purple, fontSize: 15, onPressed: () => _goTo(index + 1)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ReadingSettings extends StatefulWidget {
  final TtsService tts;
  const _ReadingSettings({required this.tts});

  @override
  State<_ReadingSettings> createState() => _ReadingSettingsState();
}

class _ReadingSettingsState extends State<_ReadingSettings> {
  List<Map<String, String>> voices = [];
  String? chosen;

  @override
  void initState() {
    super.initState();
    widget.tts.loadVoices().then((v) {
      if (mounted) setState(() => voices = v);
    });
  }

  @override
  Widget build(BuildContext context) {
    final tts = widget.tts;
    final presets = tts.speedPresets;
    const names = ['Slow', 'Normal', 'Fast'];
    return Padding(
      padding: const EdgeInsets.all(18),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Reading Speed', style: AppText.heading(20)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: [
              for (var i = 0; i < presets.length; i++)
                ChoiceChip(
                  label: Text(names[i], style: AppText.body(14, weight: FontWeight.w800)),
                  selected: (tts.speed - presets[i]).abs() < 0.01,
                  onSelected: (_) async {
                    await tts.setSpeed(presets[i]);
                    if (mounted) setState(() {});
                  },
                ),
            ],
          ),
          const SizedBox(height: 14),
          Text('Voice', style: AppText.heading(20)),
          if (voices.isEmpty)
            Text('Using the default English voice of this device.', style: AppText.body(13, color: AppColors.inkSoft))
          else
            DropdownButton<String>(
              isExpanded: true,
              value: chosen,
              hint: const Text('Choose an English voice'),
              items: [for (final v in voices) DropdownMenuItem(value: v['name'], child: Text('${v['name']} (${v['locale']})', overflow: TextOverflow.ellipsis))],
              onChanged: (name) {
                if (name == null) return;
                final v = voices.firstWhere((e) => e['name'] == name);
                tts.setVoice(v);
                setState(() => chosen = name);
              },
            ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}
