import 'question_model.dart';

class VocabEntry {
  final String word;
  final String definition;
  final String example;
  final List<String> forms; // extra lower-case spellings that should also be highlighted

  const VocabEntry(this.word, this.definition, this.example, {this.forms = const []});

  bool matches(String token) {
    final t = token.toLowerCase();
    return t == word.toLowerCase() || forms.contains(t);
  }
}

class DetailItem {
  final String label;
  final String text;
  const DetailItem(this.label, this.text);
}

class Story {
  final String title;
  final List<String> paragraphs;
  final List<VocabEntry> vocab;
  final List<DetailItem> details;
  final String moral;

  /// Non-null when the pedagogical document did not contain the passage and a draft was written.
  final String? draftNotice;

  const Story({
    required this.title,
    required this.paragraphs,
    required this.vocab,
    required this.details,
    required this.moral,
    this.draftNotice,
  });

  String get fullText => paragraphs.join(' ');
}

class LearnCard {
  final String emoji;
  final String title;
  final String body;
  final String? example;
  const LearnCard(this.emoji, this.title, this.body, {this.example});
}

enum StepType { sort, sequence, choice, text }

class SortCardData {
  final String text;
  final String category;
  final String emoji;
  const SortCardData(this.text, this.category, {this.emoji = ''});
}

class SeqItem {
  final String title;
  final String detail;
  final String emoji;
  final String clue;
  const SeqItem(this.title, {this.detail = '', this.emoji = '', this.clue = ''});
}

class ChoiceItem {
  final String label; // e.g. "Character" (story-map section) - may be empty
  final String prompt;
  final List<String> options;
  final List<int> answers; // correct option indexes (one for single choice)
  final String clue;
  const ChoiceItem(this.label, this.prompt, this.options, this.answers, {this.clue = ''});
  bool get multi => answers.length > 1;
}

class TextPrompt {
  final String label;
  final String hint;
  const TextPrompt(this.label, {this.hint = ''});
}

class ActivityStep {
  final StepType type;
  final String title;
  final String instruction;
  final List<String> hints;
  final List<String> categories; // sort
  final List<SortCardData> cards; // sort
  final List<SeqItem> sequence; // sequence (listed in the CORRECT order)
  final bool showTimeline; // sequence: show visual timeline + replay after success
  final List<ChoiceItem> choices; // choice
  final List<TextPrompt> prompts; // text
  final String? modelAnswer; // text

  const ActivityStep({
    required this.type,
    required this.title,
    required this.instruction,
    this.hints = const [],
    this.categories = const [],
    this.cards = const [],
    this.sequence = const [],
    this.showTimeline = false,
    this.choices = const [],
    this.prompts = const [],
    this.modelAnswer,
  });
}

class ActivityDef {
  final String title;
  final String intro;
  final List<ActivityStep> steps;
  final List<DetailItem> summary; // optional "completed story map"
  const ActivityDef({
    required this.title,
    required this.intro,
    required this.steps,
    this.summary = const [],
  });
}

class Quest {
  final int week;
  final String topic; // label shown on the quest map list
  final String storyTitle;
  final String introQuote;
  final String competencyChunk;
  final String officialHeading; // heading printed in the source document
  final List<String> objectives;
  final Story story;
  final List<LearnCard> learnCards;
  final ActivityDef explore;
  final ActivityDef simulate;
  final String playTitle;
  final List<Question> questions;
  final String badgeName;
  final String badgeEmoji;
  final String emoji;
  final List<String> reviewFlags; // notes for teacher review

  const Quest({
    required this.week,
    required this.topic,
    required this.storyTitle,
    required this.introQuote,
    required this.competencyChunk,
    required this.officialHeading,
    required this.objectives,
    required this.story,
    required this.learnCards,
    required this.explore,
    required this.simulate,
    required this.playTitle,
    required this.questions,
    required this.badgeName,
    required this.badgeEmoji,
    required this.emoji,
    this.reviewFlags = const [],
  });
}
