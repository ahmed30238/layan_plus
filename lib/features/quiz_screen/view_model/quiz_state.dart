/// Model for Question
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

/// Model for Answer
class Answer {
  final String name;
  final String subtitle;

  const Answer({
    required this.name,
    required this.subtitle,
  });
}

/// Base State
abstract class QuizState {}

/// Initial State - عند بداية الكويز
class QuizInitial extends QuizState {}

/// Loading State - عند تحميل الأسئلة
class QuizLoading extends QuizState {}

/// Question State - عند عرض سؤال
class QuizQuestionState extends QuizState {}

/// Result State - عند انتهاء الكويز وعرض النتيجة
class QuizResultState extends QuizState {}

/// Error State - عند حدوث خطأ
class QuizError extends QuizState {}