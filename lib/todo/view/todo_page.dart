import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/todo_bloc.dart';
import '../bloc/todo_state.dart';
import 'todo_input.dart';
import 'todo_filter_bar.dart';
import 'todo_list.dart';

class TodoPage extends StatelessWidget {
  const TodoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Todo Bloc App')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: BlocBuilder<TodoBloc, TodoState>(
          builder: (context, state) {
            if (state is TodoLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is TodoLoaded) {
              return Column(
                children: [
                  TodoInput(),
                  const SizedBox(height: 12),
                  TodoFilterBar(selected: state.filter),
                  const SizedBox(height: 12),
                  Expanded(child: TodoList(todos: state.filteredTodos)),
                  Text('Total: ${state.todos.length}'),
                ],
              );
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}
