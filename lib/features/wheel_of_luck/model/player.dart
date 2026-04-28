class Player {
  final String id;
  final String name;
  final String imageUrl;
  int score;
  bool isActive;

  Player({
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
}
