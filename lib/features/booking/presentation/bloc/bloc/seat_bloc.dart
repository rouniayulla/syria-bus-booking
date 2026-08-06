import 'package:bloc/bloc.dart'; // Core bloc package
import 'package:busapp/features/booking/data/models/seat_model.dart';
import 'package:meta/meta.dart'; // For @immutable annotation
import 'package:equatable/equatable.dart'; // For value equality in states/events
import 'dart:developer' as developer; // For debug logging

part 'seat_event.dart'; // Link to event file
part 'seat_state.dart'; // Link to state file

class SeatLayoutBloc extends Bloc<SeatLayoutEvent, SeatLayoutState> {
  // Initial state of the Bloc
  SeatLayoutBloc() : super(const SeatLayoutInitial()) {
    // Register event handlers
    on<InitializeSeatLayoutEvent>(_onInitializeSeatLayout);
    on<ToggleSeatSelectionEvent>(_onToggleSeatSelection);
  }

  // Handler for InitializeSeatLayoutEvent
  void _onInitializeSeatLayout(
      InitializeSeatLayoutEvent event, Emitter<SeatLayoutState> emit) {
    final List<List<int>> seatMatrixInput = event.seatMatrix;
    final int rows = seatMatrixInput.length;
    final int cols = seatMatrixInput.isNotEmpty ? seatMatrixInput[0].length : 0;

    // Create a mutable list of lists of Seats for initial setup
    final List<List<Seat>> newSeats = List.generate(
      rows,
      (r) => List.generate(cols, (c) {
        final seatType = seatMatrixInput[r][c];
        switch (seatType) {
          case 0: // Empty space/aisle
            return Seat(id: 'E-$r-$c', row: r, col: c, seatNumber: -1, status: SeatStatus.empty);
          case 1: // Regular passenger seat
            return Seat(id: 'S-$r-$c', row: r, col: c, seatNumber: 0, status: SeatStatus.available); // Number assigned below
          case 2: // Driver's seat
            return Seat(id: 'Driver', row: r, col: c, seatNumber: 0, status: SeatStatus.driver);
          default: // Fallback for unexpected input
            return Seat(id: 'Inv-$r-$c', row: r, col: c, seatNumber: -1, status: SeatStatus.empty);
        }
      }),
    );

    // Assign sequential seat numbers to passenger seats
    int currentSeatNumber = 1;
    for (int r = 0; r < rows; r++) {
      for (int c = 0; c < cols; c++) {
        if (newSeats[r][c].status == SeatStatus.available) {
          newSeats[r][c] = newSeats[r][c].copyWith(seatNumber: currentSeatNumber++);
        }
      }
    }

    // Apply initially booked seats from event data
    for (final bookedSeat in event.initiallyBookedSeats) {
      if (bookedSeat.row < rows && bookedSeat.col < cols) {
        final existingSeat = newSeats[bookedSeat.row][bookedSeat.col];
        // Only mark as booked if it's currently available or selected (can't book driver/empty)
        if (existingSeat.status == SeatStatus.available || existingSeat.status == SeatStatus.selected) {
          newSeats[bookedSeat.row][bookedSeat.col] = existingSeat.copyWith(status: SeatStatus.booked);
        }
      }
    }

    // Apply initially selected seats from event data
    // Important: A seat can't be selected if it's already booked or not an available seat
    List<Seat> currentSelectedSeats = [];
    for (final selectedSeat in event.initiallySelectedSeats) {
      if (selectedSeat.row < rows && selectedSeat.col < cols) {
        final existingSeat = newSeats[selectedSeat.row][selectedSeat.col];
        if (existingSeat.status == SeatStatus.available) { // Can only select an available seat
          newSeats[selectedSeat.row][selectedSeat.col] = existingSeat.copyWith(status: SeatStatus.selected);
          currentSelectedSeats.add(newSeats[selectedSeat.row][selectedSeat.col]);
        }
      }
    }

    // Emit the new loaded state
    emit(SeatLayoutLoaded(
      seats: newSeats,
      selectedSeats: currentSelectedSeats,
      rows: rows,
      cols: cols,
    ));
  }

  // Handler for ToggleSeatSelectionEvent
  void _onToggleSeatSelection(
      ToggleSeatSelectionEvent event, Emitter<SeatLayoutState> emit) {
    // Only process if the current state is SeatLayoutLoaded
    if (state is! SeatLayoutLoaded) {
      developer.log('ToggleSeatSelectionEvent received in non-loaded state. Ignoring.');
      return;
    }

    final currentState = state as SeatLayoutLoaded;
    final int targetRow = event.row;
    final int targetCol = event.col;

    // Check bounds
    if (targetRow < 0 || targetRow >= currentState.rows ||
        targetCol < 0 || targetCol >= currentState.cols) {
      developer.log('ToggleSeatSelectionEvent: Invalid seat coordinates ($targetRow, $targetCol).');
      return;
    }

    // Create deep copies to ensure immutability
    final List<List<Seat>> updatedSeats = currentState.seats.map((row) => List<Seat>.from(row)).toList();
    final List<Seat> updatedSelectedSeats = List<Seat>.from(currentState.selectedSeats);

    final Seat seatToToggle = updatedSeats[targetRow][targetCol];

    if (seatToToggle.status == SeatStatus.available) {
      // Select the seat
      final updatedSeat = seatToToggle.copyWith(status: SeatStatus.selected);
      updatedSeats[targetRow][targetCol] = updatedSeat;
      updatedSelectedSeats.add(updatedSeat);
      developer.log('Seat ${seatToToggle.seatNumber} selected.');
    } else if (seatToToggle.status == SeatStatus.selected) {
      // Deselect the seat
      final updatedSeat = seatToToggle.copyWith(status: SeatStatus.available);
      updatedSeats[targetRow][targetCol] = updatedSeat;
      updatedSelectedSeats.remove(seatToToggle); // Equatable helps here for object removal
      developer.log('Seat ${seatToToggle.seatNumber} deselected.');
    }
    // Do nothing if seat is booked, driver, or empty

    // Emit the new loaded state with updated data
    emit(SeatLayoutLoaded(
      seats: updatedSeats,
      selectedSeats: updatedSelectedSeats,
      rows: currentState.rows,
      cols: currentState.cols,
    ));
  }
}