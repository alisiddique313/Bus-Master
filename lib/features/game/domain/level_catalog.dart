import 'bus.dart';
import 'level_definition.dart';
import 'passenger.dart';
import 'passenger_color.dart';

class LevelCatalog {
  const LevelCatalog();

  static const int totalLevels = 100;

  LevelDefinition level(int number) {
    if (number < 1 || number > totalLevels) {
      throw RangeError.range(number, 1, totalLevels, 'number');
    }

    final colorCount = 2 + ((number - 1) ~/ 15).clamp(0, 3).toInt();
    final capacity = 2 + ((number - 1) ~/ 25).clamp(0, 3).toInt();
    final colors = PassengerColor.values.take(colorCount).toList();
    final queue = <Passenger>[];

    // Interleave colours so each level starts with a mixed passenger line.
    for (var round = 0; round < capacity; round++) {
      final offset = (number + round) % colors.length;
      for (var index = 0; index < colors.length; index++) {
        final color = colors[(index + offset) % colors.length];
        queue.add(Passenger(
          id: 'L$number-P${queue.length + 1}',
          color: color,
        ));
      }
    }

    final buses = [
      for (var index = 0; index < colors.length; index++)
        Bus(
          id: 'L$number-B${index + 1}',
          color: colors[index],
          capacity: capacity,
        ),
    ];

    return LevelDefinition(
      number: number,
      name: _levelName(number),
      queue: queue,
      buses: buses,
    );
  }

  String _levelName(int number) {
    if (number <= 10) return 'First Routes';
    if (number <= 25) return 'City Streets';
    if (number <= 45) return 'Busy Junctions';
    if (number <= 70) return 'Rush Hour';
    if (number <= 90) return 'Traffic Master';
    return 'Grand Tour';
  }
}
