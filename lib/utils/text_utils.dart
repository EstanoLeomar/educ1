/// Splits a paragraph into sentences (keeps trailing spaces so the pieces re-join exactly).
List<String> splitSentences(String text) {
  final re = RegExp(r'[^.!?]+[.!?]+[”"’]*\s*');
  final out = re.allMatches(text).map((m) => m.group(0)!).toList();
  final consumed = out.fold<int>(0, (a, s) => a + s.length);
  if (consumed < text.length) {
    final rest = text.substring(consumed);
    if (rest.trim().isNotEmpty) out.add(rest);
  }
  return out.isEmpty ? [text] : out;
}

/// Removes leading/trailing punctuation from a token ("“Kaalimyon,”" -> "Kaalimyon").
String coreWord(String token) =>
    token.replaceAll(RegExp(r'^[^A-Za-z0-9]+|[^A-Za-z0-9]+$'), '');

String percentText(double v) => '${v.toStringAsFixed(1)}%';
