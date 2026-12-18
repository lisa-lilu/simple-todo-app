import 'package:flutter/material.dart';

class Todo {
  Todo({required this.id, required this.title, this.done = false});
  final String id;
  String title;
  bool done;
}

class TodoStore extends ChangeNotifier {
  final List<Todo> todos = [];
  ThemeMode themeMode = ThemeMode.light;

  Todo? _lastRemoved;
  int _lastIndex = 0;

  int indexOf(String id) => todos.indexWhere((t) => t.id == id);

  Todo? byId(String id) {
    final i = indexOf(id);
    return i < 0 ? null : todos[i];
  }

  void add(String title) {
    todos.insert(
      0,
      Todo(id: DateTime.now().microsecondsSinceEpoch.toString(), title: title),
    );
    notifyListeners();
  }

  Todo remove(String id) {
    final i = indexOf(id);
    final t = todos.removeAt(i);
    _lastRemoved = t;
    _lastIndex = i;
    notifyListeners();
    return t;
  }

  int? undo() {
    final t = _lastRemoved;
    if (t == null) return null;
    final i = _lastIndex.clamp(0, todos.length);
    todos.insert(i, t);
    _lastRemoved = null;
    notifyListeners();
    return i;
  }

  void toggle(Todo t) {
    t.done = !t.done;
    notifyListeners();
  }

  void update(String id, String title) {
    final t = byId(id);
    if (t == null) return;
    t.title = title;
    notifyListeners();
  }

  void toggleTheme() {
    themeMode =
        themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }
}