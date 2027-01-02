class Note {
  final int id;
  final String title;
  final String content;
  final bool isPinned;
  final DateTime creationTime;
  final DateTime lastUpdated;

  Note({
    required this.id,
    required this.title,
    required this.content,
    required this.isPinned,
    required this.creationTime,
    required this.lastUpdated,
  });

  Note copyWith(
    String? title,
    String? content,
    bool? isPinned,
    DateTime? lastUpdated,
  ) {
    return Note(
      id: id,
      title: title ?? this.title,
      content: content ?? this.content,
      isPinned: isPinned ?? this.isPinned,
      creationTime: creationTime,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }
}
