import 'part3.dart';
import 'part2.dart';

List<Todo> addTodo(List<Todo> todos, String text, Category category, Priority priority) {
  final newTodo = Todo(
    id: DateTime.now().millisecondsSinceEpoch.toString(),
    text: text,
    isDone: false,
    category: category,
    priority: priority,
  );
  return [...todos, newTodo];
}

List<Todo> deleteTodo(List<Todo> todos, String id) {
  return todos.where((t) => t.id != id).toList();
}

List<Todo> toggleTodo(List<Todo> todos, String id) {
  return todos.map((t) {
    if (t.id == id) {
      return t.copyWith(isDone: !t.isDone);
    }
    return t;
  }).toList();
}

void main() {
  var todos = [
    Todo(id: "1", text: "Morning run", isDone: false, category: Category.health, priority: Priority.mid),
    Todo(id: "2", text: "Design review", isDone: false, category: Category.work, priority: Priority.high),
    Todo(id: "3", text: "Read 30 pages", isDone: true, category: Category.personal, priority: Priority.low),
  ];

  final doneTodos = todos.where((t) => t.isDone).toList();
  print("Done: ${doneTodos.length}");

  final textList = todos.map((t) => t.text).toList();
  print(textList);

  bool hasUrgent = todos.any((t) => t.priority == Priority.high);
  print("Has urgent task: $hasUrgent");

  final updatedTodos = [
    ...todos,
    Todo(id: "4", text: "Sketch logos", isDone: false, category: Category.creative, priority: Priority.mid),
  ];
  print("Total todos: ${updatedTodos.length}");

  var newTodos = addTodo(todos, "Buy coffee", Category.personal, Priority.low);
  print("After add: ${newTodos.length} todos");

  newTodos = toggleTodo(newTodos, newTodos.first.id);
  print("First todo done: ${newTodos.first.isDone}");

  newTodos = deleteTodo(newTodos, newTodos.last.id);
  print("After delete: ${newTodos.length} todos");
}