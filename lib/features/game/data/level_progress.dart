import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class LevelProgress {
  const LevelProgress({
    this.unlockedLevel = 1,
    this.coins = 0,
    this.bestStars = const {},
  });

  final int unlockedLevel;
  final int coins;
  final Map<int, int> bestStars;

  int starsFor(int level) => bestStars[level] ?? 0;
}

class LevelProgressRepository {
  static const _storageKey = 'bus_master.level_progress.v1';

  Future<LevelProgress> load() async {
    final preferences = await SharedPreferences.getInstance();
    final raw = preferences.getString(_storageKey);
    if (raw == null) return const LevelProgress();

    try {
      final data = jsonDecode(raw) as Map<String, dynamic>;
      final storedStars = data['bestStars'] as Map<String, dynamic>? ?? {};
      return LevelProgress(
        unlockedLevel:
            (data['unlockedLevel'] as num?)?.toInt().clamp(1, 100).toInt() ?? 1,
        coins: (data['coins'] as num?)?.toInt() ?? 0,
        bestStars: {
          for (final entry in storedStars.entries)
            int.parse(entry.key): (entry.value as num)
                .toInt()
                .clamp(0, 3)
                .toInt(),
        },
      );
    } on FormatException {
      return const LevelProgress();
    } on TypeError {
      return const LevelProgress();
    }
  }

  Future<LevelProgress> completeLevel(int level, int stars) async {
    if (level < 1 || level > 100) {
      throw RangeError.range(level, 1, 100, 'level');
    }
    if (stars < 0 || stars > 3) {
      throw RangeError.range(stars, 0, 3, 'stars');
    }

    final current = await load();
    final best = {...current.bestStars};
    final previousBest = best[level] ?? 0;
    if (stars > previousBest) best[level] = stars;

    final updated = LevelProgress(
      unlockedLevel: level >= 100
          ? 100
          : (level + 1 > current.unlockedLevel
                ? level + 1
                : current.unlockedLevel),
      coins: current.coins + ((stars - previousBest).clamp(0, 3).toInt() * 10),
      bestStars: best,
    );

    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(
      _storageKey,
      jsonEncode({
        'unlockedLevel': updated.unlockedLevel,
        'coins': updated.coins,
        'bestStars': {
          for (final entry in updated.bestStars.entries)
            entry.key.toString(): entry.value,
        },
      }),
    );
    return updated;
  }
}
