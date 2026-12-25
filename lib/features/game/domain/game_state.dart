import 'bus.dart';
import 'passenger.dart';

enum GameStatus { playing, won, lost }

class GameState {
  GameState({
    required List<Passenger> queue,
    required List<Bus> buses,
    this.moves = 0,
    this.status = GameStatus.playing,
  })  : queue = List.unmodifiable(queue),
        buses = List.unmodifiable(buses);

  final List<Passenger> queue;
  final List<Bus> buses;
  final int moves;
  final GameStatus status;

  int get waitingCount => queue.length;
  bool get isComplete => status == GameStatus.won;
}
