import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'store.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _listKey = GlobalKey<AnimatedListState>();
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _add() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    context.read<TodoStore>().add(text);
    _listKey.currentState?.insertItem(0,
        duration: const Duration(milliseconds: 300));
    _controller.clear();
  }

  void _delete(Todo t) {
    final store = context.read<TodoStore>();
    final index = store.indexOf(t.id);
    if (index < 0) return;
    final removed = store.remove(t.id);

    _listKey.currentState?.removeItem(
      index,
      (context, animation) => _tile(context, removed, animation),
      duration: const Duration(milliseconds: 300),
    );

    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: const Text('Task deleted'),
          action: SnackBarAction(
            label: 'UNDO',
            onPressed: () {
              final i = store.undo();
              if (i != null) {
                _listKey.currentState?.insertItem(i,
                    duration: const Duration(milliseconds: 300));
              }
            },
          ),
        ),
      );
  }

  Widget _tile(BuildContext context, Todo t, Animation<double> animation) {
    final scheme = Theme.of(context).colorScheme;
    final base = Theme.of(context).textTheme.bodyLarge!;
    return SizeTransition(
      sizeFactor: animation,
      child: FadeTransition(
        opacity: animation,
        child: Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            leading: Checkbox(
              value: t.done,
              onChanged: (_) => context.read<TodoStore>().toggle(t),
            ),
            title: AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 250),
              style: base.copyWith(
                decoration:
                    t.done ? TextDecoration.lineThrough : TextDecoration.none,
                color: t.done ? scheme.outline : scheme.onSurface,
              ),
              child: Text(t.title),
            ),
            onTap: () => context.read<TodoStore>().toggle(t),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit_outlined),
                  tooltip: 'Edit',
                  onPressed: () => context.push('/edit/${t.id}'),
                ),
                IconButton(
                  icon: const Icon(Icons.delete_outline),
                  tooltip: 'Delete',
                  onPressed: () => _delete(t),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final store = context.watch<TodoStore>();
    final isDark = store.themeMode == ThemeMode.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Tasks'),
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
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    onSubmitted: (_) => _add(),
                    decoration: InputDecoration(
                      hintText: 'Add a task...',
                      filled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(onPressed: _add, child: const Text('Add')),
              ],
            ),
            const SizedBox(height: 12),
            Expanded(
              child: AnimatedList(
                key: _listKey,
                initialItemCount: store.todos.length,
                itemBuilder: (context, index, animation) =>
                    _tile(context, store.todos[index], animation),
              ),
            ),
          ],
        ),
      ),
    );
  }
}