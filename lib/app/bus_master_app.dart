import 'package:flutter/material.dart';

import '../core/theme/game_theme.dart';
import '../features/home/home_screen.dart';

class BusMasterApp extends StatelessWidget {
  const BusMasterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bus Master',
      debugShowCheckedModeBanner: false,
      theme: GameTheme.light,
      home: const HomeScreen(),
    );
  }
}
