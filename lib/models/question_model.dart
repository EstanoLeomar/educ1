class Question {
  final int number; // official item number in the answer key (1-60)
  final String text;
  final List<String> options; // A, B, C, D in document order
  final int answer; // index of the correct option
  final String? keyNote; // set when the app deviates from the printed answer key

  const Question(this.number, this.text, this.options, this.answer, {this.keyNote});

  String get letter => String.fromCharCode(65 + answer);
}
