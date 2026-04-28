import 'package:flutter_bloc/flutter_bloc.dart';
import 'quiz_state.dart';

class QuizCubit extends Cubit<QuizState> {
  QuizCubit() : super(QuizInitial());

  // Constants
  static const int _pointsPerQuestion = 10;

  // Private variables - كل الداتا موجودة هنا
  List<Question> _questions = [];
  int _currentQuestionIndex = 0;
  int _score = 0;
  int _correctAnswersCount = 0;
  int _wrongAnswersCount = 0;
  int? _selectedAnswerIndex;
  bool _isAnswerSubmitted = false;

  // Getters للوصول للداتا من الـ UI
  Question get currentQuestion => _questions[_currentQuestionIndex];
  int get currentQuestionIndex => _currentQuestionIndex;
  int get totalQuestions => _questions.length;
  int get score => _score;
  int? get selectedAnswerIndex => _selectedAnswerIndex;
  bool get isAnswerSubmitted => _isAnswerSubmitted;
  int get correctAnswersCount => _correctAnswersCount;
  int get wrongAnswersCount => _wrongAnswersCount;
  double get percentage => (_correctAnswersCount / _questions.length) * 100;

  /// بداية الكويز - تحميل الأسئلة
  void startQuiz() {
    emit(QuizLoading());

    try {
      // هنا يمكنك تحميل الأسئلة من API أو من قاعدة بيانات
      // حالياً سنستخدم أسئلة ثابتة للتجربة
      _questions = _getQuestions();
      _currentQuestionIndex = 0;
      _score = 0;
      _correctAnswersCount = 0;
      _wrongAnswersCount = 0;
      _selectedAnswerIndex = null;
      _isAnswerSubmitted = false;

      if (_questions.isEmpty) {
        emit(QuizError());
        return;
      }

      emit(QuizQuestionState());
    } catch (e) {
      emit(QuizError());
    }
  }

  /// اختيار إجابة
  void selectAnswer(int answerIndex) {
    if (state is! QuizQuestionState) return;
    if (_isAnswerSubmitted) return; // منع تغيير الإجابة بعد التأكيد

    _selectedAnswerIndex = answerIndex;
    emit(QuizQuestionState());
  }

  /// تأكيد الإجابة وعرض النتيجة
  void submitAnswer() {
    if (state is! QuizQuestionState) return;
    if (_selectedAnswerIndex == null) return;
    if (_isAnswerSubmitted) return;

    final isCorrect =
        _selectedAnswerIndex == currentQuestion.correctAnswerIndex;

    // تحديث النقاط والإحصائيات
    if (isCorrect) {
      _score += _pointsPerQuestion;
      _correctAnswersCount++;
    } else {
      _wrongAnswersCount++;
    }

    _isAnswerSubmitted = true;

    // تحديث الحالة لإظهار الإجابة الصحيحة
    emit(QuizQuestionState());
  }

  /// الانتقال للسؤال التالي
  void nextQuestion() {
    if (state is! QuizQuestionState) return;
    if (!_isAnswerSubmitted) {
      // يجب تأكيد الإجابة أولاً
      return;
    }

    _currentQuestionIndex++;

    // التحقق من انتهاء الأسئلة
    if (_currentQuestionIndex >= _questions.length) {
      emit(QuizResultState());
    } else {
      _selectedAnswerIndex = null;
      _isAnswerSubmitted = false;
      emit(QuizQuestionState());
    }
  }

  /// إعادة بدء الكويز
  void restartQuiz() {
    startQuiz();
  }

  /// الخروج من الكويز
  void exitQuiz() {
    emit(QuizInitial());
  }

  /// الحصول على الأسئلة (يمكن استبدالها بـ API call)
  List<Question> _getQuestions() {
    return [
      const Question(
        text: 'من هو النبي الذي ابتلعه الحوت؟',
        answers: [
          Answer(name: 'يونس', subtitle: 'عليه السلام'),
          Answer(name: 'موسى', subtitle: 'عليه السلام'),
          Answer(name: 'عيسى', subtitle: 'عليه السلام'),
          Answer(name: 'نوح', subtitle: 'عليه السلام'),
        ],
        correctAnswerIndex: 0,
      ),
      const Question(
        text: 'كم عدد أركان الإسلام؟',
        answers: [
          Answer(name: 'ثلاثة', subtitle: 'أركان'),
          Answer(name: 'أربعة', subtitle: 'أركان'),
          Answer(name: 'خمسة', subtitle: 'أركان'),
          Answer(name: 'ستة', subtitle: 'أركان'),
        ],
        correctAnswerIndex: 2,
      ),
      const Question(
        text: 'ما هي أول سورة في القرآن الكريم؟',
        answers: [
          Answer(name: 'البقرة', subtitle: 'سورة'),
          Answer(name: 'الفاتحة', subtitle: 'سورة'),
          Answer(name: 'الإخلاص', subtitle: 'سورة'),
          Answer(name: 'الناس', subtitle: 'سورة'),
        ],
        correctAnswerIndex: 1,
      ),
      const Question(
        text: 'من هو خاتم الأنبياء والمرسلين؟',
        answers: [
          Answer(name: 'موسى', subtitle: 'عليه السلام'),
          Answer(name: 'عيسى', subtitle: 'عليه السلام'),
          Answer(name: 'محمد', subtitle: 'صلى الله عليه وسلم'),
          Answer(name: 'إبراهيم', subtitle: 'عليه السلام'),
        ],
        correctAnswerIndex: 2,
      ),
      const Question(
        text: 'كم عدد الصلوات المفروضة في اليوم؟',
        answers: [
          Answer(name: 'ثلاث', subtitle: 'صلوات'),
          Answer(name: 'أربع', subtitle: 'صلوات'),
          Answer(name: 'خمس', subtitle: 'صلوات'),
          Answer(name: 'ست', subtitle: 'صلوات'),
        ],
        correctAnswerIndex: 2,
      ),
      const Question(
        text: 'في أي شهر فرض الصيام؟',
        answers: [
          Answer(name: 'شعبان', subtitle: 'شهر'),
          Answer(name: 'رمضان', subtitle: 'شهر'),
          Answer(name: 'شوال', subtitle: 'شهر'),
          Answer(name: 'ذو الحجة', subtitle: 'شهر'),
        ],
        correctAnswerIndex: 1,
      ),
      const Question(
        text: 'ما هو اسم الغار الذي اختبأ فيه النبي أثناء الهجرة؟',
        answers: [
          Answer(name: 'غار جبل', subtitle: 'النور'),
          Answer(name: 'غار ثور', subtitle: 'الجبل'),
          Answer(name: 'غار أحد', subtitle: 'الجبل'),
          Answer(name: 'غار الطائف', subtitle: 'الجبل'),
        ],
        correctAnswerIndex: 1,
      ),
      const Question(
        text: 'كم عدد سور القرآن الكريم؟',
        answers: [
          Answer(name: '110', subtitle: 'سورة'),
          Answer(name: '112', subtitle: 'سورة'),
          Answer(name: '114', subtitle: 'سورة'),
          Answer(name: '116', subtitle: 'سورة'),
        ],
        correctAnswerIndex: 2,
      ),
      const Question(
        text: 'من هو أول الخلفاء الراشدين؟',
        answers: [
          Answer(name: 'عمر بن الخطاب', subtitle: 'رضي الله عنه'),
          Answer(name: 'أبو بكر الصديق', subtitle: 'رضي الله عنه'),
          Answer(name: 'عثمان بن عفان', subtitle: 'رضي الله عنه'),
          Answer(name: 'علي بن أبي طالب', subtitle: 'رضي الله عنه'),
        ],
        correctAnswerIndex: 1,
      ),
      const Question(
        text: 'ما هي الليلة التي نزل فيها القرآن؟',
        answers: [
          Answer(name: 'ليلة الإسراء', subtitle: 'والمعراج'),
          Answer(name: 'ليلة القدر', subtitle: 'المباركة'),
          Answer(name: 'ليلة النصف', subtitle: 'من شعبان'),
          Answer(name: 'ليلة الجمعة', subtitle: 'المباركة'),
        ],
        correctAnswerIndex: 1,
      ),
    ];
  }

  /// الحصول على النقاط لكل سؤال (للاستخدام في UI)
  static int get pointsPerQuestion => _pointsPerQuestion;
}
