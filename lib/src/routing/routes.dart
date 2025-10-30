import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../features/home/home_page.dart';
import '../features/onboarding/splash_page.dart';
import '../features/preview/preview_page.dart';
import '../features/saved/saved_page.dart';
import '../features/favorites/favorites_page.dart';
import '../features/menu/menu_page.dart';
import '../features/dm/direct_message_page.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'splash',
      pageBuilder: (context, state) => const NoTransitionPage(child: SplashPage()),
    ),
    GoRoute(
      path: '/home',
      name: 'home',
      pageBuilder: (context, state) => const NoTransitionPage(child: HomePage()),
    ),
    GoRoute(
      path: '/preview',
      name: 'preview',
      builder: (context, state) => PreviewPage(item: state.extra),
    ),
    GoRoute(
      path: '/saved',
      name: 'saved',
      pageBuilder: (context, state) => const NoTransitionPage(child: SavedPage()),
    ),
    GoRoute(
      path: '/favorites',
      name: 'favorites',
      pageBuilder: (context, state) => const NoTransitionPage(child: FavoritesPage()),
    ),
    GoRoute(
      path: '/menu',
      name: 'menu',
      pageBuilder: (context, state) => const NoTransitionPage(child: MenuPage()),
    ),
    GoRoute(
      path: '/dm',
      name: 'dm',
      pageBuilder: (context, state) => const NoTransitionPage(child: DirectMessagePage()),
    ),
  ],
);