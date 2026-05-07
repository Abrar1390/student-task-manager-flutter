// lib/models/task.dart

class Task {
  String id;
  String title;
  String description; 
  bool isCompleted;

  Task({
    required this.id, 
    required this.title, 
    this.description = '', 
    this.isCompleted = false,
  });

  // 1. Encodes the object into a Map for SharedPreferences
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'isCompleted': isCompleted,
    };
  }

  // 2. Decodes the Map from SharedPreferences back into an object
  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'] ?? '',
      title: map['title'] ?? 'Untitled',
      description: map['description'] ?? '', 
      isCompleted: map['isCompleted'] ?? false,
    );
  }
}