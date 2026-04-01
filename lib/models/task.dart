enum Priority { low, medium, high }

// ✅ CATEGORY ENUM
enum Category { workout, meeting, shopping, work, travel }

class Task {
  String title;
  String description;
  DateTime date;
  Priority priority;
  Category category;
  bool isDone;

  Task({
    required this.title,
    required this.description,
    required this.date,
    required this.priority,
    required this.category,
    this.isDone = false,
  });

  // 🔄 TO MAP (SAVE)
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'date': date.toIso8601String(),
      'priority': priority.index,
      'category': category.index,
      'isDone': isDone,
    };
  }

  // 🔄 FROM MAP (LOAD)
  factory Task.fromMap(Map map) {
    return Task(
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      date: map['date'] != null ? DateTime.parse(map['date']) : DateTime.now(),

      // ✅ SAFE PRIORITY
      priority:
          (map['priority'] is int && map['priority'] < Priority.values.length)
              ? Priority.values[map['priority']]
              : Priority.low,

      // ✅ SAFE CATEGORY
      category:
          (map['category'] is int && map['category'] < Category.values.length)
              ? Category.values[map['category']]
              : Category.workout,

      isDone: map['isDone'] ?? false,
    );
  }

  // ✨ OPTIONAL (BEST PRACTICE)
  Task copyWith({
    String? title,
    String? description,
    DateTime? date,
    Priority? priority,
    Category? category,
    bool? isDone,
  }) {
    return Task(
      title: title ?? this.title,
      description: description ?? this.description,
      date: date ?? this.date,
      priority: priority ?? this.priority,
      category: category ?? this.category,
      isDone: isDone ?? this.isDone,
    );
  }
}
