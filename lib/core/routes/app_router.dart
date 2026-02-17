import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:technosoft_task/presentation/screens/favorites_screen.dart';
import 'package:technosoft_task/presentation/screens/users_screen.dart';

class AppRouter {
  static const String users = '/';
  static const String favorites = '/favorites';

  static final GoRouter router = GoRouter(
    initialLocation: users,
    routes: [
      GoRoute(
        path: users,
        name: 'users',
        pageBuilder: (context, state) =>
            MaterialPage(key: state.pageKey, child: const UsersScreen()),
      ),
      GoRoute(
        path: favorites,
        name: 'favorites',
        pageBuilder: (context, state) =>
            MaterialPage(key: state.pageKey, child: const FavoritesScreen()),
      ),
    ],
  );
}
