class Todo {
  final String title;
  final bool done;

  const Todo({required this.title, this.done = false});

  Todo copyWith({bool? done}) {
    return Todo(title: title, done: done ?? this.done);
  }
}
