import 'package:flutter_bloc/flutter_bloc.dart';
import 'todo_event.dart';
import 'todo_state.dart';
import '../model/todo.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  TodoBloc() : super(const TodoLoading()) {
    on<LoadTodos>(_onLoad);
    on<AddTodo>(_onAdd);
    on<RemoveTodo>(_onRemove);
    on<ToggleTodo>(_onToggle);
    on<ChangeFilter>(_onChangeFilter);
  }

  final List<Todo> _todos = [];
  String _filter = 'all';

  Future<void> _onLoad(LoadTodos event, Emitter<TodoState> emit) async {
    await Future.delayed(const Duration(seconds: 1));
    emit(TodoLoaded(todos: List.from(_todos), filter: _filter));
  }

  void _onAdd(AddTodo event, Emitter<TodoState> emit) {
    _todos.add(Todo(title: event.title));
    emit(TodoLoaded(todos: List.from(_todos), filter: _filter));
  }

  void _onRemove(RemoveTodo event, Emitter<TodoState> emit) {
    _todos.removeAt(event.index);
    emit(TodoLoaded(todos: List.from(_todos), filter: _filter));
  }

  void _onToggle(ToggleTodo event, Emitter<TodoState> emit) {
    _todos[event.index] = _todos[event.index].copyWith(
      done: !_todos[event.index].done,
    );
    emit(TodoLoaded(todos: List.from(_todos), filter: _filter));
  }

  void _onChangeFilter(ChangeFilter event, Emitter<TodoState> emit) {
    _filter = event.filter;
    emit(TodoLoaded(todos: List.from(_todos), filter: _filter));
  }
}
