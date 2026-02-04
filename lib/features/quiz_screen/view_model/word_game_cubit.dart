import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:layan_plus/features/quiz_screen/view_model/word_game_state.dart';

class WordGameCubit extends Cubit<WordGameState> {
  WordGameCubit() : super(WordGameState());

  final List<Map<String, String>> questions = [
    {'word': 'اليم', 'answer': 'البحر'},
    {'word': 'الشمس', 'answer': 'النهار'},
    {'word': 'القمر', 'answer': 'الليل'},
    {'word': 'المطر', 'answer': 'السماء'},
  ];

  int currentQuestionIndex = 0;
  int totalScore = 0;
  bool isAnswerRevealed = false;
  int totalQuestions = 4;
  int correctAnswers = 1;

  void revealAnswer() {
    isAnswerRevealed = true;
    emit(WordGameState());
  }

  void nextQuestion() {
    if (currentQuestionIndex < questions.length - 1) {
      currentQuestionIndex++;
      isAnswerRevealed = false;
      emit(WordGameState());
    }
  }

  void resetGame() {
    currentQuestionIndex = 0;
    totalScore = 0;
    isAnswerRevealed = false;
    correctAnswers = 1;
    emit(WordGameState());
  }

  String getCurrentWord() {
    if (currentQuestionIndex < questions.length) {
      return questions[currentQuestionIndex]['word'] ?? '';
    }
    return '';
  }

  String getCurrentAnswer() {
    if (currentQuestionIndex < questions.length) {
      return questions[currentQuestionIndex]['answer'] ?? '';
    }
    return '';
  }

  bool isLastQuestion() {
    return currentQuestionIndex >= questions.length - 1;
  }
}
