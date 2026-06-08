class Note {
  final String noteId;
  final String userId;
  final String title;
  final String content;
  final String subject;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<String> tags;
  final bool isFavorite;
  final String? color; // hex color
  final int? wordCount;

  Note({
    required this.noteId,
    required this.userId,
    required this.title,
    required this.content,
    required this.subject,
    required this.createdAt,
    required this.updatedAt,
    this.tags = const [],
    this.isFavorite = false,
    this.color,
    this.wordCount,
  });

  Map<String, dynamic> toJson() {
    return {
      'noteId': noteId,
      'userId': userId,
      'title': title,
      'content': content,
      'subject': subject,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'tags': tags,
      'isFavorite': isFavorite,
      'color': color,
      'wordCount': wordCount,
    };
  }

  factory Note.fromJson(Map<String, dynamic> json) {
    return Note(
      noteId: json['noteId'] ?? '',
      userId: json['userId'] ?? '',
      title: json['title'] ?? '',
      content: json['content'] ?? '',
      subject: json['subject'] ?? '',
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : DateTime.now(),
      tags: List<String>.from(json['tags'] ?? []),
      isFavorite: json['isFavorite'] ?? false,
      color: json['color'],
      wordCount: json['wordCount'],
    );
  }

  Note copyWith({
    String? noteId,
    String? userId,
    String? title,
    String? content,
    String? subject,
    DateTime? createdAt,
    DateTime? updatedAt,
    List<String>? tags,
    bool? isFavorite,
    String? color,
    int? wordCount,
  }) {
    return Note(
      noteId: noteId ?? this.noteId,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      content: content ?? this.content,
      subject: subject ?? this.subject,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      tags: tags ?? this.tags,
      isFavorite: isFavorite ?? this.isFavorite,
      color: color ?? this.color,
      wordCount: wordCount ?? this.wordCount,
    );
  }
}
