import 'part2.dart';

class Todo {
  final String id;
  final String text;
  final bool isDone;
  final Category category;
  final Priority priority;

  const Todo({
    required this.id,
    required this.text,
    required this.isDone,
    required this.category,
    required this.priority,
  });

  Todo copyWith({
    String? id,
    String? text,
    bool? isDone,
    Category? category,
    Priority? priority,
  }) {
    return Todo(
      id: id ?? this.id,
      text: text ?? this.text,
      isDone: isDone ?? this.isDone,
      category: category ?? this.category,
      priority: priority ?? this.priority,
    );
  }
}

void main() {
  final todo = Todo(
    id: "1",
    text: "Morning run",
    isDone: false,
    category: Category.health,
    priority: Priority.mid,
  );

  print("Todo: ${todo.text}, Done: ${todo.isDone}, Category: ${todo.category.emoji}, Priority: ${todo.priority.label}");

  final updatedTodo = todo.copyWith(isDone: true);
  print("Updated Todo Done: ${updatedTodo.isDone}");
}