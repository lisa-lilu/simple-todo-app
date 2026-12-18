import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'detail_screen.dart';
import 'home_screen.dart';
import 'store.dart';

CustomTransitionPage<void> _slide(GoRouterState state, Widget child) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionsBuilder: (context, animation, secondary, child) {
      final offset = Tween(begin: const Offset(1, 0), end: Offset.zero)
          .chain(CurveTween(curve: Curves.easeOutCubic));
      return SlideTransition(position: animation.drive(offset), child: child);
    },
  );
}

final _router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/todo/new',
      pageBuilder: (context, state) => _slide(state, const DetailScreen()),
    ),
    GoRoute(
      path: '/todo/:id',
      pageBuilder: (context, state) =>
          _slide(state, DetailScreen(id: state.pathParameters['id'])),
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
      title: 'My Todos',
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