import 'package:bus_master/features/game/data/level_progress.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('starts with only the first level unlocked', () async {
    final progress = await LevelProgressRepository().load();

    expect(progress.unlockedLevel, 1);
    expect(progress.coins, 0);
    expect(progress.bestStars, isEmpty);
  });

  test('completion unlocks the next level and saves best stars', () async {
    final repository = LevelProgressRepository();

    final first = await repository.completeLevel(1, 3);
    final improved = await repository.completeLevel(1, 2);
    final second = await repository.load();

    expect(first.unlockedLevel, 2);
    expect(first.coins, 30);
    expect(improved.starsFor(1), 3);
    expect(second.unlockedLevel, 2);
    expect(second.starsFor(1), 3);
    expect(second.coins, 30);
  });
}
