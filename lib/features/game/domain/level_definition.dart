import 'bus.dart';
import 'passenger.dart';

class LevelDefinition {
  LevelDefinition({
    required this.number,
    required this.name,
    required List<Passenger> queue,
    required List<Bus> buses,
  })  : queue = List.unmodifiable(queue),
        buses = List.unmodifiable(buses);

  final int number;
  final String name;
  final List<Passenger> queue;
  final List<Bus> buses;

  int get passengerCount => queue.length;
  int get busCount => buses.length;
}
