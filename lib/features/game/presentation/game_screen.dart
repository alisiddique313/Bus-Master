import 'package:flutter/material.dart';

import '../../../core/theme/game_theme.dart';
import '../domain/boarding_engine.dart';
import '../domain/boarding_result.dart';
import '../domain/bus.dart';
import '../domain/game_state.dart';
import '../domain/level_definition.dart';
import '../data/level_progress.dart';
import '../domain/passenger.dart';
import '../domain/passenger_color.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key, required this.level});

  final LevelDefinition level;

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  final _engine = const BoardingEngine();
  final _progressRepository = LevelProgressRepository();
  late GameState _game;

  @override
  void initState() {
    super.initState();
    _reset();
  }

  void _reset() {
    _game = GameState(
      queue: widget.level.queue,
      buses: widget.level.buses,
    );
