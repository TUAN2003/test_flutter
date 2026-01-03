import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/todo_bloc.dart';
import '../bloc/todo_event.dart';

class TodoFilterBar extends StatelessWidget {
  final String selected;

  const TodoFilterBar({super.key, required this.selected});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildChip(context, 'all'),
        _buildChip(context, 'done'),
        _buildChip(context, 'undone'),
      ],
    );
  }

  Widget _buildChip(BuildContext context, String value) {
    return ChoiceChip(
      label: Text(value.toUpperCase()),
      selected: selected == value,
      onSelected: (_) {
        context.read<TodoBloc>().add(ChangeFilter(value));
      },
    );
  }
}
