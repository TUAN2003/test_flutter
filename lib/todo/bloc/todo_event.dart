abstract class TodoEvent {
  const TodoEvent();
}

class LoadTodos extends TodoEvent {}

class AddTodo extends TodoEvent {
  final String title;
  const AddTodo(this.title);
}

class RemoveTodo extends TodoEvent {
  final int index;
  const RemoveTodo(this.index);
}

class ToggleTodo extends TodoEvent {
  final int index;
  const ToggleTodo(this.index);
}

class ChangeFilter extends TodoEvent {
  final String filter; // all | done | undone
  const ChangeFilter(this.filter);
}
