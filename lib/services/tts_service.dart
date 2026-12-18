import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';

import '../utils/text_utils.dart';

enum TtsStatus { idle, speaking, paused }

/// Read-aloud service built on flutter_tts (standard platform text-to-speech:
/// Android TTS engine, or the browser's speechSynthesis on Flutter Web).
/// This is NOT AI voice generation. Voices depend on the device/browser.
///
/// Reading is done sentence by sentence so the screen can highlight the current sentence
/// and so Pause/Resume works on every platform (pause = stop, resume = restart that sentence).
class TtsService extends ChangeNotifier {
  final FlutterTts _tts = FlutterTts();
  bool _ready = false;
  bool supported = true;

  TtsStatus status = TtsStatus.idle;
  String? activeId;
  int currentSentence = -1;
  double speed = kIsWeb ? 1.0 : 0.5;
  String? lastError;

  int _token = 0;
  Completer<void>? _sentenceDone;
  List<String> _sentences = [];
  int _resumeIndex = 0;
  VoidCallback? _onFinished;

  /// Slow / Normal / Fast presets (web uses a different rate scale than Android).
  List<double> get speedPresets => kIsWeb ? [0.7, 1.0, 1.3] : [0.35, 0.5, 0.65];

  bool isActive(String id) => activeId == id && status != TtsStatus.idle;
  bool isActivePrefix(String prefix) =>
      activeId != null && activeId!.startsWith(prefix) && status != TtsStatus.idle;

  Future<void> _ensureReady() async {
    if (_ready) return;
    try {
      await _tts.setLanguage('en-US');
      await _tts.setSpeechRate(speed);
      await _tts.setPitch(1.0);
      await _tts.setVolume(1.0);
      _tts.setCompletionHandler(() => _complete());
      _tts.setCancelHandler(() => _complete());
      _tts.setErrorHandler((msg) {
        lastError = msg.toString();
        _complete();
      });
      _ready = true;
    } catch (e) {
      supported = false;
      lastError = '$e';
    }
  }

  void _complete() {
    final c = _sentenceDone;
    if (c != null && !c.isCompleted) c.complete();
  }

  Future<void> speakText(String id, String text, {VoidCallback? onFinished}) =>
      speakSentences(id, splitSentences(text), onFinished: onFinished);

  Future<void> speakWord(String word) => speakSentences('word:$word', [word]);

  Future<void> speakSentences(String id, List<String> sentences,
      {int startAt = 0, VoidCallback? onFinished}) async {
    await _ensureReady();
    if (!supported) {
      notifyListeners();
      return;
    }
    final wasBusy = status != TtsStatus.idle;
    final my = ++_token;
    try {
      await _tts.stop();
    } catch (_) {}
    if (wasBusy) await Future.delayed(const Duration(milliseconds: 150));
    if (my != _token) return;
    activeId = id;
    _sentences = sentences;
    _resumeIndex = startAt;
    _onFinished = onFinished;
    status = TtsStatus.speaking;
    notifyListeners();
    unawaited(_runLoop(my));
  }

  Future<void> _runLoop(int my) async {
    var i = _resumeIndex;
    while (i < _sentences.length) {
      if (my != _token) return;
      currentSentence = i;
      _resumeIndex = i;
      notifyListeners();
      _sentenceDone = Completer<void>();
      final text = _sentences[i].trim();
      if (text.isNotEmpty) {
        try {
          await _tts.speak(text);
        } catch (e) {
          lastError = '$e';
          _complete();
        }
        final words = text.split(' ').length;
        await _sentenceDone!.future.timeout(Duration(seconds: 6 + words), onTimeout: () {});
      }
      if (my != _token) return;
      i++;
    }
    if (my != _token) return;
    status = TtsStatus.idle;
    activeId = null;
    currentSentence = -1;
    final cb = _onFinished;
    _onFinished = null;
    notifyListeners();
    cb?.call();
  }

  Future<void> pause() async {
    if (status != TtsStatus.speaking) return;
    _token++;
    try {
      await _tts.stop();
    } catch (_) {}
    status = TtsStatus.paused;
    notifyListeners();
  }

  Future<void> resume() async {
    if (status != TtsStatus.paused || activeId == null) return;
    await speakSentences(activeId!, _sentences, startAt: _resumeIndex, onFinished: _onFinished);
  }

  /// [notify] = false is used from dispose() to avoid notifying while the tree is unmounting.
  Future<void> stop({bool notify = true}) async {
    _token++;
    _onFinished = null;
    status = TtsStatus.idle;
    activeId = null;
    currentSentence = -1;
    if (notify) notifyListeners();
    if (!_ready) return;
    try {
      await _tts.stop();
    } catch (_) {}
  }

  void refresh() => notifyListeners();

  Future<void> setSpeed(double value) async {
    speed = value;
    await _ensureReady();
    if (supported) {
      try {
        await _tts.setSpeechRate(value);
      } catch (_) {}
    }
    if (status == TtsStatus.speaking && activeId != null) {
      await speakSentences(activeId!, _sentences, startAt: _resumeIndex, onFinished: _onFinished);
    } else {
      notifyListeners();
    }
  }

  /// English voices available on this device/browser: [{'name':..., 'locale':...}].
  Future<List<Map<String, String>>> loadVoices() async {
    await _ensureReady();
    final out = <Map<String, String>>[];
    try {
      final raw = await _tts.getVoices;
      if (raw is List) {
        for (final v in raw) {
          if (v is Map) {
            final name = '${v['name']}';
            final locale = '${v['locale']}';
            if (locale.toLowerCase().startsWith('en')) {
              out.add({'name': name, 'locale': locale});
            }
          }
        }
      }
    } catch (_) {}
    return out;
  }

  Future<void> setVoice(Map<String, String> voice) async {
    await _ensureReady();
    try {
      await _tts.setVoice(voice);
    } catch (_) {}
  }

  @override
  void dispose() {
    _token++;
    try {
      _tts.stop();
    } catch (_) {}
    super.dispose();
  }
}
