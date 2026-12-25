import 'package:bus_master/features/game/domain/level_catalog.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const catalog = LevelCatalog();

  test('creates exactly 100 levels with gradually increasing complexity', () {
    final first = catalog.level(1);
    final middle = catalog.level(50);
    final finalLevel = catalog.level(100);

    expect(LevelCatalog.totalLevels, 100);
    expect(first.queue, hasLength(4));
    expect(first.buses, hasLength(2));
    expect(middle.queue.length, greaterThan(first.queue.length));
    expect(finalLevel.queue, hasLength(25));
    expect(finalLevel.buses, hasLength(5));
  });

  test('every generated level has enough matching seats for its queue', () {
    for (var number = 1; number <= LevelCatalog.totalLevels; number++) {
      final level = catalog.level(number);
      for (final bus in level.buses) {
        final passengerCount = level.queue
            .where((passenger) => passenger.color == bus.color)
            .length;
        expect(passengerCount, bus.capacity, reason: 'Level $number');
      }
    }
  });

  test('rejects level numbers outside the catalog', () {
    expect(() => catalog.level(0), throwsRangeError);
    expect(() => catalog.level(101), throwsRangeError);
  });
}
