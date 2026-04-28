import 'dart:math' as math;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'wheel_of_luck_state.dart';

class WheelOfLuckCubit extends Cubit<WheelOfLuckState> {
  WheelOfLuckCubit() : super(WheelOfLuckInitial());

  // قائمة الأسئلة
  final List<Question> _questions = const [
    Question(id: '1', text: 'كم عدد سور القرآن الكريم؟', points: 10),
    Question(id: '2', text: 'ما هي أطول سورة في القرآن الكريم؟', points: 10),
    Question(id: '3', text: 'كم عدد أركان الإسلام؟', points: 10),
    Question(id: '4', text: 'من هو خاتم الأنبياء والمرسلين؟', points: 10),
  ];

  int _currentQuestionIndex = 0;

  /// تهيئة اللعبة بالاعبين
  void initializeGame({
    required List<String> playerNames,
    required List<String> playerImages,
  }) {
    final players = List.generate(
      playerNames.length,
      (index) => Player(
        id: 'player_$index',
        name: playerNames[index],
        imageUrl: playerImages[index],
        score: 0,
        isActive: index == 1, // ليلى هي اللاعب النشط في البداية
      ),
    );

    emit(
      WheelOfLuckLoaded(
        players: players,
        currentRound: 1,
        totalRounds: 4,
        currentPlayerIndex: 1, // ليلى
        wheelRotation: 0.0,
      ),
    );
  }

  /// بدء دوران العجلة
  void spinWheel() {
    final currentState = state;
    if (currentState is! WheelOfLuckLoaded) return;

    // حساب الدوران العشوائي (4 لفات كاملة + زاوية عشوائية)
    final random = math.Random();
    final randomAngle = random.nextDouble() * math.pi * 2;
    final targetRotation = math.pi * 8 + randomAngle;

    emit(
      WheelSpinning(
        players: currentState.players,
        currentRound: currentState.currentRound,
        totalRounds: currentState.totalRounds,
        currentPlayerIndex: currentState.currentPlayerIndex,
        targetRotation: targetRotation,
      ),
    );
  }

  /// إيقاف العجلة وعرض السؤال
  void stopWheel() {
    final currentState = state;
    if (currentState is! WheelSpinning) return;

    // الانتقال لحالة التوقف أولاً
    emit(
      WheelStopped(
        players: currentState.players,
        currentRound: currentState.currentRound,
        totalRounds: currentState.totalRounds,
        currentPlayerIndex: currentState.currentPlayerIndex,
        wheelRotation: currentState.targetRotation,
      ),
    );

    // ثم عرض السؤال
    _showQuestion();
  }

  /// عرض السؤال الحالي
  void _showQuestion() {
    final currentState = state;
    if (currentState is! WheelStopped) return;

    // الحصول على السؤال الحالي
    final question = _questions[_currentQuestionIndex];

    emit(
      QuestionShowing(
        players: currentState.players,
        currentQuestion: question,
        currentRound: currentState.currentRound,
        totalRounds: currentState.totalRounds,
        currentPlayerIndex: currentState.currentPlayerIndex,
        wheelRotation: currentState.wheelRotation,
      ),
    );
  }

  /// عندما يختار المستخدم اللاعب الذي أجاب
  void selectAnsweringPlayer(String playerId) {
    final currentState = state;
    if (currentState is! QuestionShowing) return;

    // إيجاد اللاعب المختار
    final playerIndex = currentState.players.indexWhere(
      (p) => p.id == playerId,
    );
    if (playerIndex == -1) return;

    final selectedPlayer = currentState.players[playerIndex];

    // إضافة النقاط للاعب
    final updatedPlayers = List<Player>.from(currentState.players);
    updatedPlayers[playerIndex] = selectedPlayer.copyWith(
      score: selectedPlayer.score + currentState.currentQuestion.points,
    );

    emit(
      QuestionAnswered(
        players: updatedPlayers,
        answeredQuestion: currentState.currentQuestion,
        answeringPlayer: updatedPlayers[playerIndex],
        currentRound: currentState.currentRound,
        totalRounds: currentState.totalRounds,
        currentPlayerIndex: currentState.currentPlayerIndex,
        wheelRotation: currentState.wheelRotation,
      ),
    );
  }

  /// الانتقال للسؤال التالي
  void nextQuestion() {
    final currentState = state;
    if (currentState is! QuestionAnswered) return;

    _currentQuestionIndex++;

    // التحقق من انتهاء الأسئلة
    if (_currentQuestionIndex >= _questions.length) {
      _completeGame(currentState.players);
      return;
    }

    // الانتقال للجولة التالية
    final nextRound = currentState.currentRound + 1;
    if (nextRound > currentState.totalRounds) {
      _completeGame(currentState.players);
      return;
    }

    // تحديث اللاعب النشط (التناوب)
    final nextPlayerIndex =
        (currentState.currentPlayerIndex + 1) % currentState.players.length;

    final updatedPlayers = currentState.players
        .asMap()
        .map(
          (index, player) => MapEntry(
            index,
            player.copyWith(isActive: index == nextPlayerIndex),
          ),
        )
        .values
        .toList();

    emit(
      WheelOfLuckLoaded(
        players: updatedPlayers,
        currentRound: nextRound,
        totalRounds: currentState.totalRounds,
        currentPlayerIndex: nextPlayerIndex,
        wheelRotation: 0.0,
      ),
    );
  }

  /// إنهاء اللعبة وتحديد الفائز
  void _completeGame(List<Player> players) {
    // إيجاد الفائز (اللاعب صاحب أعلى نقاط)
    final winner = players.reduce((a, b) => a.score > b.score ? a : b);

    emit(GameCompleted(players: players, winner: winner));
  }

  /// إعادة تشغيل اللعبة
  void restartGame() {
    _currentQuestionIndex = 0;
    final currentState = state;

    if (currentState is GameCompleted) {
      final resetPlayers = currentState.players
          .asMap()
          .map(
            (index, player) => MapEntry(
              index,
              player.copyWith(score: 0, isActive: index == 1),
            ),
          )
          .values
          .toList();

      emit(
        WheelOfLuckLoaded(
          players: resetPlayers,
          currentRound: 1,
          totalRounds: 4,
          currentPlayerIndex: 1,
          wheelRotation: 0.0,
        ),
      );
    }
  }

  void exitGame() {
    emit(WheelOfLuckInitial());
    _currentQuestionIndex = 0;
  }
}
