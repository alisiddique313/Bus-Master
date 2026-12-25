import 'package:flutter/material.dart';

import '../../../core/theme/game_theme.dart';
import '../data/level_progress.dart';
import '../domain/level_catalog.dart';
import 'game_screen.dart';

class LevelSelectScreen extends StatefulWidget {
  const LevelSelectScreen({super.key});

  @override
  State<LevelSelectScreen> createState() => _LevelSelectScreenState();
}

class _LevelSelectScreenState extends State<LevelSelectScreen> {
  final _progressRepository = LevelProgressRepository();
  late Future<LevelProgress> _progressFuture;

  @override
  void initState() {
    super.initState();
    _progressFuture = _progressRepository.load();
  }

  Future<void> _openLevel(int number) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => GameScreen(level: LevelCatalog().level(number)),
      ),
    );
    if (mounted) {
      setState(() => _progressFuture = _progressRepository.load());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ADVENTURE MAP'),
        centerTitle: true,
      ),
      body: FutureBuilder<LevelProgress>(
        future: _progressFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return const Center(child: Text('Could not load your progress.'));
          }
          final progress = snapshot.data ?? const LevelProgress();
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Choose your route',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Complete levels to unlock new stops.',
                            style: TextStyle(color: GameColors.muted),
                          ),
                        ],
                      ),
                    ),
                    _CoinPill(coins: progress.coins),
                  ],
                ),
              ),
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.fromLTRB(18, 4, 18, 24),
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 12,
                    childAspectRatio: .9,
                  ),
                  itemCount: LevelCatalog.totalLevels,
                  itemBuilder: (context, index) {
                    final number = index + 1;
                    final unlocked = number <= progress.unlockedLevel;
                    return _LevelTile(
                      number: number,
                      unlocked: unlocked,
                      stars: progress.starsFor(number),
                      onTap: unlocked ? () => _openLevel(number) : null,
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _CoinPill extends StatelessWidget {
  const _CoinPill({required this.coins});

  final int coins;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.monetization_on_rounded,
              color: GameColors.yellow,
              size: 18,
            ),
            const SizedBox(width: 5),
            Text(
              '$coins',
              style: const TextStyle(fontWeight: FontWeight.w900),
            ),
          ],
        ),
      );
}

class _LevelTile extends StatelessWidget {
  const _LevelTile({
    required this.number,
    required this.unlocked,
    required this.stars,
    required this.onTap,
  });

  final int number;
  final bool unlocked;
  final int stars;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Material(
        color: unlocked ? Colors.white : const Color(0xFFEAE7E0),
        borderRadius: BorderRadius.circular(17),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(17),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                unlocked ? Icons.directions_bus_rounded : Icons.lock_rounded,
                color: unlocked ? GameColors.coral : GameColors.muted,
                size: 25,
              ),
              const SizedBox(height: 5),
              Text(
                '$number',
                style: const TextStyle(
                  color: GameColors.ink,
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 3),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  3,
                  (index) => Icon(
                    Icons.star_rounded,
                    size: 11,
                    color: index < stars
                        ? GameColors.yellow
                        : GameColors.muted.withValues(alpha: .25),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
}
