import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'store.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _delete(BuildContext context, Todo t) {
    final store = context.read<TodoStore>();
    store.remove(t.id);
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: const Text('Todo deleted'),
          action: SnackBarAction(label: 'UNDO', onPressed: store.undo),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final store = context.watch<TodoStore>();
    final isDark = store.themeMode == ThemeMode.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Todos'),
        actions: [
          IconButton(
            tooltip: 'Toggle theme',
            icon: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              transitionBuilder: (child, anim) =>
                  RotationTransition(turns: anim, child: child),
              child: Icon(
                isDark ? Icons.light_mode : Icons.dark_mode,
                key: ValueKey(isDark),
              ),
            ),
            onPressed: store.toggleTheme,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Add todo',
        onPressed: () => context.push('/todo/new'),
        child: const Icon(Icons.add),
      ),
      body: store.todos.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('No todos yet.'),
                  const SizedBox(height: 12),
                  FilledButton(
                    onPressed: () => context.push('/todo/new'),
                    child: const Text('Add your first todo'),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: store.todos.length,
              itemBuilder: (context, i) {
                final t = store.todos[i];
                return _TodoTile(
                  key: ValueKey(t.id),
                  todo: t,
                  onDelete: () => _delete(context, t),
                );
              },
            ),
    );
  }
}

class _TodoTile extends StatelessWidget {
  const _TodoTile({super.key, required this.todo, required this.onDelete});
  final Todo todo;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final base = Theme.of(context).textTheme.bodyLarge!;
    final due = todo.due;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 300),
      builder: (context, v, child) => Opacity(
        opacity: v,
        child: Transform.translate(offset: Offset(0, 12 * (1 - v)), child: child),
      ),
      child: Card(
        margin: const EdgeInsets.only(bottom: 8),
        child: ListTile(
          leading: Checkbox(
            value: todo.done,
            onChanged: (_) => context.read<TodoStore>().toggle(todo),
          ),
          title: AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 250),
            style: base.copyWith(
              decoration:
                  todo.done ? TextDecoration.lineThrough : TextDecoration.none,
              color: todo.done ? scheme.outline : scheme.onSurface,
            ),
            child: Text(todo.title),
          ),
          subtitle: due == null
              ? null
              : Text(MaterialLocalizations.of(context).formatMediumDate(due)),
          onTap: () => context.push('/todo/${todo.id}'),
          trailing: IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: 'Delete',
            onPressed: onDelete,
          ),
        ),
      ),
    );
  }
}