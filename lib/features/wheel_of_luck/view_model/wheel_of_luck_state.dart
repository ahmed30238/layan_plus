import 'package:equatable/equatable.dart';

// Models
class Player extends Equatable {
  final String id;
  final String name;
  final String imageUrl;
  final int score;
  final bool isActive;

  const Player({
    required this.id,
    required this.name,
    required this.imageUrl,
    this.score = 0,
    this.isActive = false,
  });

  Player copyWith({
    String? id,
    String? name,
    String? imageUrl,
    int? score,
    bool? isActive,
  }) {
    return Player(
      id: id ?? this.id,
      name: name ?? this.name,
      imageUrl: imageUrl ?? this.imageUrl,
      score: score ?? this.score,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  List<Object?> get props => [id, name, imageUrl, score, isActive];
}

class Question extends Equatable {
  final String id;
  final String text;
  final int points;

  const Question({
    required this.id,
    required this.text,
    this.points = 10,
  });

  @override
  List<Object?> get props => [id, text, points];
}

// States
abstract class WheelOfLuckState extends Equatable {
  @override
  List<Object?> get props => [];
}

class WheelOfLuckInitial extends WheelOfLuckState {}

class WheelOfLuckLoaded extends WheelOfLuckState {
  final List<Player> players;
  final int currentRound;
  final int totalRounds;
  final int currentPlayerIndex;
  final double wheelRotation;

  WheelOfLuckLoaded({
    required this.players,
    this.currentRound = 1,
    this.totalRounds = 4,
    this.currentPlayerIndex = 0,
    this.wheelRotation = 0.0,
  });

  WheelOfLuckLoaded copyWith({
    List<Player>? players,
    int? currentRound,
    int? totalRounds,
    int? currentPlayerIndex,
    double? wheelRotation,
  }) {
    return WheelOfLuckLoaded(
      players: players ?? this.players,
      currentRound: currentRound ?? this.currentRound,
      totalRounds: totalRounds ?? this.totalRounds,
      currentPlayerIndex: currentPlayerIndex ?? this.currentPlayerIndex,
      wheelRotation: wheelRotation ?? this.wheelRotation,
    );
  }

  @override
  List<Object?> get props => [
    players,
    currentRound,
    totalRounds,
    currentPlayerIndex,
    wheelRotation,
  ];
}

class WheelSpinning extends WheelOfLuckState {
  final List<Player> players;
  final int currentRound;
  final int totalRounds;
  final int currentPlayerIndex;
  final double targetRotation;

  WheelSpinning({
    required this.players,
    required this.currentRound,
    required this.totalRounds,
    required this.currentPlayerIndex,
    required this.targetRotation,
  });

  @override
  List<Object?> get props => [
    players,
    currentRound,
    totalRounds,
    currentPlayerIndex,
    targetRotation,
  ];
}

class WheelStopped extends WheelOfLuckState {
  final List<Player> players;
  final int currentRound;
  final int totalRounds;
  final int currentPlayerIndex;
  final double wheelRotation;

  WheelStopped({
    required this.players,
    required this.currentRound,
    required this.totalRounds,
    required this.currentPlayerIndex,
    required this.wheelRotation,
  });

  @override
  List<Object?> get props => [
    players,
    currentRound,
    totalRounds,
    currentPlayerIndex,
    wheelRotation,
  ];
}

class QuestionShowing extends WheelOfLuckState {
  final List<Player> players;
  final Question currentQuestion;
  final int currentRound;
  final int totalRounds;
  final int currentPlayerIndex;
  final double wheelRotation;

  QuestionShowing({
    required this.players,
    required this.currentQuestion,
    required this.currentRound,
    required this.totalRounds,
    required this.currentPlayerIndex,
    required this.wheelRotation,
  });

  @override
  List<Object?> get props => [
    players,
    currentQuestion,
    currentRound,
    totalRounds,
    currentPlayerIndex,
    wheelRotation,
  ];
}

class QuestionAnswered extends WheelOfLuckState {
  final List<Player> players;
  final Question answeredQuestion;
  final Player answeringPlayer;
  final int currentRound;
  final int totalRounds;
  final int currentPlayerIndex;
  final double wheelRotation;

  QuestionAnswered({
    required this.players,
    required this.answeredQuestion,
    required this.answeringPlayer,
    required this.currentRound,
    required this.totalRounds,
    required this.currentPlayerIndex,
    required this.wheelRotation,
  });

  @override
  List<Object?> get props => [
    players,
    answeredQuestion,
    answeringPlayer,
    currentRound,
    totalRounds,
    currentPlayerIndex,
    wheelRotation,
  ];
}

class GameCompleted extends WheelOfLuckState {
  final List<Player> players;
  final Player winner;

  GameCompleted({
    required this.players,
    required this.winner,
  });

  @override
  List<Object?> get props => [players, winner];
}