import 'package:bus_master/features/game/domain/boarding_engine.dart';
import 'package:bus_master/features/game/domain/boarding_result.dart';
import 'package:bus_master/features/game/domain/bus.dart';
import 'package:bus_master/features/game/domain/game_state.dart';
import 'package:bus_master/features/game/domain/passenger.dart';
import 'package:bus_master/features/game/domain/passenger_color.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const engine = BoardingEngine();

  GameState state({
    required List<Passenger> queue,
    required List<Bus> buses,
  }) => GameState(queue: queue, buses: buses);

  test('boards matching passengers without changing other queue order', () {
    final initial = state(
      queue: const [
        Passenger(id: 'p1', color: PassengerColor.blue),
        Passenger(id: 'p2', color: PassengerColor.coral),
        Passenger(id: 'p3', color: PassengerColor.blue),
        Passenger(id: 'p4', color: PassengerColor.yellow),
      ],
      buses: const [
        Bus(id: 'b1', color: PassengerColor.blue, capacity: 2),
        Bus(id: 'b2', color: PassengerColor.coral, capacity: 2),
      ],
    );

    final result = engine.boardBus(initial, 'b1');

    expect(result.succeeded, isTrue);
    expect(result.boarded, 2);
    expect(result.state!.queue.map((p) => p.id), ['p2', 'p4']);
    expect(result.state!.buses.map((b) => b.id), ['b2']);
    expect(result.state!.moves, 1);
    expect(result.state!.status, GameStatus.playing);
  });

  test('keeps a partially filled bus available for another turn', () {
    final initial = state(
      queue: const [
        Passenger(id: 'p1', color: PassengerColor.mint),
      ],
      buses: const [
        Bus(id: 'b1', color: PassengerColor.mint, capacity: 3),
      ],
    );

    final result = engine.boardBus(initial, 'b1');

    expect(result.boarded, 1);
    expect(result.state!.buses.single.passengers, 1);
    expect(result.state!.status, GameStatus.won);
  });

  test('rejects a bus when no matching passenger is waiting', () {
    final initial = state(
      queue: const [
        Passenger(id: 'p1', color: PassengerColor.yellow),
      ],
      buses: const [
        Bus(id: 'b1', color: PassengerColor.blue, capacity: 2),
      ],
    );

    final result = engine.boardBus(initial, 'b1');

    expect(result.failure, BoardingFailure.noMatchingPassengers);
    expect(initial.queue, hasLength(1));
    expect(initial.moves, 0);
  });

  test('loses when the final bus leaves and passengers remain', () {
    final initial = state(
      queue: const [
        Passenger(id: 'p1', color: PassengerColor.blue),
        Passenger(id: 'p2', color: PassengerColor.coral),
      ],
      buses: const [
        Bus(id: 'b1', color: PassengerColor.blue, capacity: 1),
      ],
    );

    final result = engine.boardBus(initial, 'b1');

    expect(result.state!.status, GameStatus.lost);
    expect(result.state!.queue.single.id, 'p2');
  });

  test('rejects moves after the level has ended', () {
    final initial = GameState(
      queue: const [],
      buses: const [],
      status: GameStatus.won,
    );

    expect(
      engine.boardBus(initial, 'missing').failure,
      BoardingFailure.gameFinished,
    );
  });

  test('rejects an unknown bus id', () {
    final initial = state(
      queue: const [],
      buses: const [],
    );

    expect(
      engine.boardBus(initial, 'missing').failure,
      BoardingFailure.unknownBus,
    );
  });
}
