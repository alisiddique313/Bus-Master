import 'boarding_result.dart';
import 'game_state.dart';
import 'game_state.dart' show GameStatus;

/// Pure game rules. UI and animation code can safely react to the returned state.
class BoardingEngine {
  const BoardingEngine();

  BoardingResult boardBus(GameState current, String busId) {
    if (current.status != GameStatus.playing) {
      return const BoardingResult.failure(BoardingFailure.gameFinished);
    }

    final busIndex = current.buses.indexWhere((bus) => bus.id == busId);
    if (busIndex < 0) {
      return const BoardingResult.failure(BoardingFailure.unknownBus);
    }

    final bus = current.buses[busIndex];
    if (bus.isFull) {
      return const BoardingResult.failure(BoardingFailure.noSeats);
    }

    final matching = current.queue
        .where((passenger) => passenger.color == bus.color)
        .take(bus.seatsLeft)
        .toList(growable: false);

    if (matching.isEmpty) {
      return const BoardingResult.failure(
        BoardingFailure.noMatchingPassengers,
      );
    }

    final boardedIds = matching.map((passenger) => passenger.id).toSet();
    final remainingQueue = current.queue
        .where((passenger) => !boardedIds.contains(passenger.id))
        .toList(growable: false);

    final updatedBus = bus.copyWith(passengers: bus.passengers + matching.length);
    final updatedBuses = [...current.buses];
    if (updatedBus.isFull) {
      updatedBuses.removeAt(busIndex);
    } else {
      updatedBuses[busIndex] = updatedBus;
    }

    final nextStatus = remainingQueue.isEmpty
        ? GameStatus.won
        : updatedBuses.isEmpty
            ? GameStatus.lost
            : GameStatus.playing;

    return BoardingResult.success(
      GameState(
        queue: remainingQueue,
        buses: updatedBuses,
        moves: current.moves + 1,
        status: nextStatus,
      ),
      matching.length,
    );
  }
}
