import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'edit_screen.dart';
import 'home_screen.dart';
import 'store.dart';

final _router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
      routes: [
        GoRoute(
          path: 'edit/:id',
          pageBuilder: (context, state) => CustomTransitionPage(
            key: state.pageKey,
            child: EditScreen(id: state.pathParameters['id']!),
            transitionsBuilder: (context, animation, secondary, child) {
              final offset = Tween(begin: const Offset(1, 0), end: Offset.zero)
                  .chain(CurveTween(curve: Curves.easeOutCubic));
              return SlideTransition(
                  position: animation.drive(offset), child: child);
            },
          ),
        ),
      ],
    ),
  ],
);

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => TodoStore(),
      child: const TodoApp(),
    ),
  );
}

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    final mode = context.select<TodoStore, ThemeMode>((s) => s.themeMode);
    return MaterialApp.router(
      title: 'My Tasks',
      routerConfig: _router,
      themeMode: mode,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.dark,
      ),
    );
  }
}