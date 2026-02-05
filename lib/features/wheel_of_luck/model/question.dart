class Question {
  final String id;
  final String text;
  final int points;

  Question({
    required this.id,
    required this.text,
    this.points = 10,
  });
}