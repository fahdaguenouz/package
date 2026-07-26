class Note {
  final int? id;
  final String title;
  final String description;
  final int displayOrder;

  Note({
    this.id,
    required this.title,
    required this.description,
    required this.displayOrder,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'displayOrder': displayOrder,
    };
  }

  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      displayOrder: map['displayOrder'],
    );
  }

  Note copyWith({
    int? id,
    String? title,
    String? description,
    int? displayOrder,
  }) {
    return Note(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      displayOrder: displayOrder ?? this.displayOrder,
    );
  }
}
