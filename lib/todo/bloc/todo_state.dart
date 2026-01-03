import '../model/todo.dart';

abstract class TodoState {
  const TodoState();
}

class TodoLoading extends TodoState {
  const TodoLoading();
}

class TodoLoaded extends TodoState {
  final List<Todo> todos;
  final String filter;

  const TodoLoaded({required this.todos, required this.filter});

  List<Todo> get filteredTodos {
    switch (filter) {
      case 'done':
        return todos.where((t) => t.done).toList();
      case 'undone':
        return todos.where((t) => !t.done).toList();
      default:
        return todos;
    }
  }
}
