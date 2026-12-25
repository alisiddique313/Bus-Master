import 'passenger_color.dart';

class Bus {
  const Bus({
    required this.id,
    required this.color,
    required this.capacity,
    this.passengers = 0,
  })  : assert(capacity > 0),
        assert(passengers >= 0 && passengers <= capacity);

  final String id;
  final PassengerColor color;
  final int capacity;
  final int passengers;

  int get seatsLeft => capacity - passengers;
  bool get isFull => seatsLeft == 0;

  Bus copyWith({int? passengers}) => Bus(
        id: id,
        color: color,
        capacity: capacity,
        passengers: passengers ?? this.passengers,
      );
}
