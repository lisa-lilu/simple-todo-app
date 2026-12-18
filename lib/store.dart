import 'package:flutter/material.dart';

class Todo {
  Todo({
    required this.id,
    required this.title,
    this.note = '',
    this.due,
    this.done = false,
  });
  final String id;
  String title;
  String note;
  DateTime? due;
  bool done;
}

class TodoStore extends ChangeNotifier {
  final List<Todo> todos = [];
  ThemeMode themeMode = ThemeMode.light;

  Todo? _lastRemoved;
  int _lastIndex = 0;

  Todo? byId(String id) {
    final i = todos.indexWhere((t) => t.id == id);
    return i < 0 ? null : todos[i];
  }

  void add(String title, String note, DateTime? due) {
    todos.insert(
      0,
      Todo(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: title,
        note: note,
        due: due,
      ),
    );
    notifyListeners();
  }

  void update(String id, String title, String note, DateTime? due) {
    final t = byId(id);
    if (t == null) return;
    t.title = title;
    t.note = note;
    t.due = due;
    notifyListeners();
  }

  void toggle(Todo t) {
    t.done = !t.done;
    notifyListeners();
  }

  void remove(String id) {
    final i = todos.indexWhere((t) => t.id == id);
    if (i < 0) return;
    _lastRemoved = todos.removeAt(i);
    _lastIndex = i;
    notifyListeners();
  }

  void undo() {
    final t = _lastRemoved;
    if (t == null) return;
    todos.insert(_lastIndex.clamp(0, todos.length), t);
    _lastRemoved = null;
    notifyListeners();
  }

  void toggleTheme() {
    themeMode =
        themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }
}