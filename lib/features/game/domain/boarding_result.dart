import 'game_state.dart';

enum BoardingFailure { gameFinished, unknownBus, noMatchingPassengers, noSeats }

class BoardingResult {
  const BoardingResult.success(this.state, this.boarded)
    : failure = null;

  const BoardingResult.failure(this.failure)
    : state = null,
      boarded = 0;

  final GameState? state;
  final int boarded;
  final BoardingFailure? failure;

  bool get succeeded => state != null;
}
