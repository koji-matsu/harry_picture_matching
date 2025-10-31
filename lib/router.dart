import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'presentation/screens/game_screen.dart';
import 'presentation/screens/history_screen.dart';
import 'presentation/screens/spell_screen.dart';
import 'presentation/screens/start_screen.dart';

final goRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'start',
      builder: (context, state) => const StartScreen(),
    ),
    GoRoute(
      path: '/game',
      name: 'game',
      builder: (context, state) => const GameScreen(),
    ),
    GoRoute(
      path: '/history',
      name: 'history',
      builder: (context, state) => const HistoryScreen(),
    ),
    GoRoute(
      path: '/spells',
      name: 'spells',
      builder: (context, state) => const SpellScreen(),
    ),
  ],
);
