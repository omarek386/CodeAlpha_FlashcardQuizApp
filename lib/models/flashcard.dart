class Flashcard {
  final String id;
  final String front; // The question text
  final String back;  // The answer text

  Flashcard({
    required this.id,
    required this.front,
    required this.back,
  });

  /// Factory constructor to create a Flashcard from a JSON map.
  factory Flashcard.fromJson(Map<String, dynamic> json) {
    return Flashcard(
      id: json['id'] as String,
      front: json['front'] as String,
      back: json['back'] as String,
    );
  }

  /// Converts this Flashcard instance into a JSON map.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'front': front,
      'back': back,
    };
  }

  /// Returns a copy of this Flashcard with the given fields replaced.
  Flashcard copyWith({
    String? id,
    String? front,
    String? back,
  }) {
    return Flashcard(
      id: id ?? this.id,
      front: front ?? this.front,
      back: back ?? this.back,
    );
  }
}
