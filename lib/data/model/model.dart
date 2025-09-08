enum TodoStatus { idle, inProgress, done }
//
class Todo {
  final int id;
  final String title;
  final String description;
  TodoStatus status;

  Todo({
    required this.id,
    required this.title,
    required this.description,
    this.status = TodoStatus.idle,
  });

  factory Todo.fromMap(Map<String, dynamic> map) {
    return Todo(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      status: TodoStatus.values.firstWhere(
            (e) => e.toString().split('.').last == map['status'],
        orElse: () => TodoStatus.idle,
      ),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'status': status.toString().split('.').last, // Store as string
    };
  }
}

