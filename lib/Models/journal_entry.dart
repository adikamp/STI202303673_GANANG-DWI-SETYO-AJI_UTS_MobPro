class JournalEntry {
  final String id;
  final String title;
  final String content;
  final DateTime dateTime;
  final String? imagePath;

  JournalEntry({
    required this.id,
    required this.title,
    required this.content,
    required this.dateTime,
    this.imagePath,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'dateTime': dateTime.toIso8601String(),
      'imagePath': imagePath,
    };
  }

  factory JournalEntry.fromMap(Map<String, dynamic> map) {
    return JournalEntry(
      id: map['id'],
      title: map['title'],
      content: map['content'],
      dateTime: DateTime.parse(map['dateTime']),
      imagePath: map['imagePath'],
    );
  }
}
