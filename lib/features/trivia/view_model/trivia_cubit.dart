import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:layan_plus/features/trivia/view_model/trivia_state.dart';
class TriviaCubit extends Cubit<TriviaState> {
  TriviaCubit() : super(TriviaInitial()) {
    _initialize();
  }

  // Variables
  int currentQuestionIndex = 0;
  int totalPoints = 0;
  bool isCardFlipped = false;
  bool quizCompleted = false;

  // Sample questions list
  List<Map<String, String>> questions = [
    {
      'question': 'في أي سنة كانت غزوة بدر؟',
      'answer': '624 م / 2 هـ',
    },
    {
      'question': 'من هو أول خليفة في الإسلام؟',
      'answer': 'أبو بكر الصديق رضي الله عنه',
    },
    {
      'question': 'في أي سنة كان فتح مكة؟',
      'answer': '630 م / 8 هـ',
    },
  ];

  // Getters
  int get totalQuestions => questions.length;

  int get currentQuestion => currentQuestionIndex + 1;

  String get questionText => questions[currentQuestionIndex]['question'] ?? '';

  String get answerText => questions[currentQuestionIndex]['answer'] ?? '';

  bool get hasMoreQuestions => currentQuestionIndex < questions.length - 1;

  // Functions
  void _initialize() {
    emit(TriviaLoaded());
  }

  void flipCard() {
    isCardFlipped = !isCardFlipped;
    emit(TriviaAnswered());
  }

  void answerKnown() {
    totalPoints += 10;
    _moveToNextQuestion();
  }

  void answerUnknown() {
    _moveToNextQuestion();
  }

  void _moveToNextQuestion() {
    if (hasMoreQuestions) {
      currentQuestionIndex++;
      isCardFlipped = false;
      emit(TriviaLoaded());
    } else {
      // Quiz completed - navigate to results
      quizCompleted = true;
      emit(TriviaCompleted());
    }
  }

  void resetQuiz() {
    currentQuestionIndex = 0;
    totalPoints = 0;
    isCardFlipped = false;
    quizCompleted = false;
    emit(TriviaLoaded());
  }

  void exitQuiz() {
    // Handle exit logic
    resetQuiz();
  }
}