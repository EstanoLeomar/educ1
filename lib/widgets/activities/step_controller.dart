import 'package:flutter/material.dart';

class StepResult {
  final int correct;
  final int total;
  final String message;
  final String? clue;
  final bool graded; // false for written answers
  final bool complete; // false when the learner has not answered everything yet

  const StepResult({
    required this.correct,
    required this.total,
    required this.message,
    this.clue,
    this.graded = true,
    this.complete = true,
  });

  bool get perfect => graded && complete && correct == total;
}

/// A step widget registers its callbacks here so the shared control bar can drive it.
class StepController {
  StepResult Function()? check;
  VoidCallback? undo;
  VoidCallback? clear;
}
