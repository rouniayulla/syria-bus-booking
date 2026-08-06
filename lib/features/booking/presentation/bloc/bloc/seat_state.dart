part of 'seat_bloc.dart'; // Links to the main Bloc file

@immutable // Mark as immutable for good practice
abstract class SeatLayoutState extends Equatable {
  final List<List<Seat>> seats; // The 2D grid of all Seat objects
  final List<Seat> selectedSeats; // List of currently selected seats
  final int rows;
  final int cols;

  const SeatLayoutState({
    required this.seats,
    required this.selectedSeats,
    required this.rows,
    required this.cols,
  });

  // Helper method to safely get a seat from the grid
  Seat? getSeat(int row, int col) {
    if (row >= 0 && row < rows && col >= 0 && col < cols) {
      return seats[row][col];
    }
    return null;
  }

  @override
  List<Object?> get props => [seats, selectedSeats, rows, cols];
}

// Initial state before any layout is loaded
class SeatLayoutInitial extends SeatLayoutState {
  const SeatLayoutInitial() : super(seats: const [], selectedSeats: const [], rows: 0, cols: 0);
}

// State representing a fully loaded and active seat layout
class SeatLayoutLoaded extends SeatLayoutState {
  const SeatLayoutLoaded({
    required super.seats,
    required super.selectedSeats,
    required super.rows,
    required super.cols,
  });
}