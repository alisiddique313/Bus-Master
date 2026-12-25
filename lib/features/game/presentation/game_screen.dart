import 'package:flutter/material.dart';

import '../../../core/theme/game_theme.dart';
import '../data/level_progress.dart';
import '../domain/boarding_engine.dart';
import '../domain/boarding_result.dart';
import '../domain/bus.dart';
import '../domain/game_state.dart';
import '../domain/level_definition.dart';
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
  }

  Color _color(PassengerColor color) => switch (color) {
        PassengerColor.coral => GameColors.coral,
        PassengerColor.blue => GameColors.sky,
        PassengerColor.yellow => GameColors.yellow,
        PassengerColor.mint => GameColors.mint,
        PassengerColor.purple => GameColors.lavender,
      };

  Future<void> _board(Bus bus) async {
    final result = _engine.boardBus(_game, bus.id);
    if (!result.succeeded) {
      final message = switch (result.failure) {
        BoardingFailure.noMatchingPassengers =>
          'No matching passengers are waiting.',
        BoardingFailure.noSeats => 'This bus is already full.',
        BoardingFailure.unknownBus => 'That bus is no longer at the stop.',
        BoardingFailure.gameFinished => 'This level has ended.',
        null => 'That move is not available.',
      };
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    setState(() => _game = result.state!);
    if (result.state!.status == GameStatus.won) {
      final stars = _game.moves <= widget.level.busCount + 1
          ? 3
          : _game.moves <= widget.level.busCount + 3
              ? 2
              : 1;
      await _progressRepository.completeLevel(widget.level.number, stars);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text('LEVEL ${widget.level.number}'),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: 'Restart level',
            onPressed: () => setState(_reset),
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.level.name,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  _Counter(label: 'MOVES', value: _game.moves.toString()),
                ],
              ),
              const SizedBox(height: 6),
              const Text(
                'Tap a bus to collect passengers of its colour.',
                style: TextStyle(color: GameColors.muted),
              ),
              const SizedBox(height: 18),
              _SectionHeading(
                title: 'PASSENGER QUEUE',
                trailing: '${_game.waitingCount} waiting',
              ),
              const SizedBox(height: 10),
              Container(
                height: 104,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: _game.queue.isEmpty
                    ? const Center(child: Text('Everyone is on board!'))
                    : ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: _game.queue.length,
                        separatorBuilder: (context, index) =>
                            const SizedBox(width: 9),
                        itemBuilder: (context, index) {
                          final passenger = _game.queue[index];
                          return Container(
                            width: 55,
                            decoration: BoxDecoration(
                              color: _color(passenger.color),
                              borderRadius: BorderRadius.circular(17),
                            ),
                            child: const Icon(
                              Icons.face_rounded,
                              color: GameColors.ink,
                              size: 31,
                            ),
                          );
                        },
                      ),
              ),
              const SizedBox(height: 22),
              _SectionHeading(
                title: 'BUS PARKING',
                trailing: '${_game.buses.length} buses',
              ),
              const SizedBox(height: 10),
              Expanded(
                child: _game.buses.isEmpty
                    ? const Center(child: Text('No buses left at the station.'))
                    : GridView.builder(
                        itemCount: _game.buses.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          childAspectRatio: 1.42,
                        ),
                        itemBuilder: (context, index) {
                          final bus = _game.buses[index];
                          return _BusCard(
                            bus: bus,
                            color: _color(bus.color),
                            onTap: _game.status == GameStatus.playing
                                ? () => _board(bus)
                                : null,
                          );
                        },
                      ),
              ),
              if (_game.status != GameStatus.playing)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: _game.status == GameStatus.won
                        ? GameColors.mint
                        : GameColors.coral.withValues(alpha: .14),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        _game.status == GameStatus.won
                            ? Icons.celebration_rounded
                            : Icons.warning_rounded,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          _game.status == GameStatus.won
                              ? 'Great driving! Level complete.'
                              : 'No buses left. Try again!',
                          style: const TextStyle(fontWeight: FontWeight.w800),
                        ),
                      ),
                      TextButton(
                        onPressed: () => setState(_reset),
                        child: const Text('RETRY'),
                      ),
                      if (_game.status == GameStatus.won)
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: const Text('MAP'),
                        ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({required this.title, required this.trailing});

  final String title;
  final String trailing;

  @override
  Widget build(BuildContext context) => Row(
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.1,
            ),
          ),
          const Spacer(),
          Text(
            trailing,
            style: const TextStyle(
              color: GameColors.muted,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      );
}

class _Counter extends StatelessWidget {
  const _Counter({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(13),
        ),
        child: Column(
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 9,
                color: GameColors.muted,
                fontWeight: FontWeight.w900,
              ),
            ),
            Text(
              value,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
      );
}

class _BusCard extends StatelessWidget {
  const _BusCard({
    required this.bus,
    required this.color,
    required this.onTap,
  });

  final Bus bus;
  final Color color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.directions_bus_rounded, size: 42, color: color),
                const SizedBox(height: 5),
                Text(
                  bus.color.name.toUpperCase(),
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 7),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    bus.capacity,
                    (index) => Container(
                      width: 10,
                      height: 10,
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: index < bus.passengers
                            ? color
                            : GameColors.cream,
                        border: Border.all(color: color, width: 1.2),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${bus.seatsLeft} seats left',
                  style: const TextStyle(
                    fontSize: 10,
                    color: GameColors.muted,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
}
