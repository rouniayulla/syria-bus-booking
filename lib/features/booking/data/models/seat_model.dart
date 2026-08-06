import 'package:equatable/equatable.dart';

enum SeatStatus { available, booked, selected, driver, empty }

// Seat extends Equatable for easy value comparison, crucial for BLoC
class Seat extends Equatable {
  final String id;
  final int row;
  final int col; // Grid column index
  final int seatNumber; // The visible number on the seat (e.g., 1, 2, 3...)
  final SeatStatus status;

  const Seat({
    required this.id,
    required this.row,
    required this.col,
    this.seatNumber = -1, // -1 for empty/driver spots without a passenger number
    this.status = SeatStatus.available,
  });

  // Immutably updates the Seat object
  Seat copyWith({
    String? id,
    int? row,
    int? col,
    int? seatNumber,
    SeatStatus? status,
  }) {
    return Seat(
      id: id ?? this.id,
      row: row ?? this.row,
      col: col ?? this.col,
      seatNumber: seatNumber ?? this.seatNumber,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [id, row, col, seatNumber, status];
}