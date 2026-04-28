class Question {
  final String text;
  final List<Answer> answers;
  final int correctAnswerIndex;

  const Question({
    required this.text,
    required this.answers,
    required this.correctAnswerIndex,
  });
}

class Answer {
  final String name;
  final String subtitle;

  const Answer({required this.name, required this.subtitle});
}

abstract class QuizState {}

class QuizInitial extends QuizState {}

class QuizLoading extends QuizState {}

class QuizQuestionState extends QuizState {}

class QuizResultState extends QuizState {}

class QuizError extends QuizState {}
