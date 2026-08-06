part of 'seat_bloc.dart'; // Links to the main Bloc file

@immutable // Mark as immutable for good practice
abstract class SeatLayoutEvent extends Equatable {
  const SeatLayoutEvent(); // Required for Equatable
}

// Event to initialize the entire seat layout.
class InitializeSeatLayoutEvent extends SeatLayoutEvent {
  final List<List<int>> seatMatrix; // Defines the grid (0=empty, 1=seat, 2=driver)
  final List<Seat> initiallyBookedSeats; // List of seats that are pre-booked
  final List<Seat> initiallySelectedSeats; // List of seats that are pre-selected

  const InitializeSeatLayoutEvent({
    required this.seatMatrix,
    this.initiallyBookedSeats = const [],
    this.initiallySelectedSeats = const [],
  });

  @override
  List<Object?> get props => [seatMatrix, initiallyBookedSeats, initiallySelectedSeats];
}

// Event to toggle the selection status of a specific seat.
class ToggleSeatSelectionEvent extends SeatLayoutEvent {
  final int row;
  final int col;

  const ToggleSeatSelectionEvent({required this.row, required this.col});

  @override
  List<Object?> get props => [row, col];
}