import 'package:busapp/core/utils/app_colors.dart';
import 'package:busapp/core/widgets/app_button.dart';
import 'package:busapp/features/booking/data/models/seat_model.dart';
import 'package:busapp/features/booking/presentation/bloc/bloc/seat_bloc.dart';
import 'package:busapp/features/booking/presentation/pages/information_passenger_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SeatSelectionPage extends StatefulWidget {
  const SeatSelectionPage({super.key});

  @override
  State<SeatSelectionPage> createState() => _SeatSelectionPageState();
}

class _SeatSelectionPageState extends State<SeatSelectionPage> {
  final List<List<int>> _seatMatrix = const [
    [2, 0, 0, 0, 0], // Driver row
    [1, 1, 0, 1, 1],
    [1, 1, 0, 1, 1],
    [1, 1, 0, 1, 1],
    [1, 1, 0, 1, 1],
    [1, 1, 0, 1, 1],
    [1, 1, 0, 1, 1],
    [1, 1, 0, 1, 1],
    [1, 1, 0, 1, 1],
    [1, 1, 0, 1, 1],
    [1, 1, 0, 1, 1],
    [1, 1, 1, 1, 1],
  ];

  final List<Seat> _initiallyBooked = const [
    Seat(id: 'S-1-0', row: 1, col: 0),
    Seat(id: 'S-1-1', row: 1, col: 1),
    Seat(id: 'S-3-3', row: 3, col: 3),
  ];

  final List<Seat> _initiallySelected = const [
    Seat(id: 'S-1-4', row: 1, col: 4),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SeatLayoutBloc>().add(
            InitializeSeatLayoutEvent(
              seatMatrix: _seatMatrix,
              initiallyBookedSeats: _initiallyBooked,
              initiallySelectedSeats: _initiallySelected,
            ),
          );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: SafeArea(
          top: false,
          bottom: false,
          child: BlocBuilder<SeatLayoutBloc, SeatLayoutState>(
            builder: (context, state) {
              if (state is SeatLayoutInitial) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is SeatLayoutLoaded) {
                return LayoutBuilder(
                  builder: (context, constraints) {
                    // احسب ارتفاع كل صف ديناميكياً
                    final bottomButtonHeight = 60.h;
                    final legendHeight = 40.h;
                    final topSpacing = 60.h;
                    final availableHeight = constraints.maxHeight -
                        bottomButtonHeight -
                        legendHeight -
                        topSpacing -
                        20.h; // بعض المساحة padding إضافي
                    final rowHeight = availableHeight / state.rows;

                    return Column(
                      children: [
                        SizedBox(height: topSpacing),

                        // Driver + Legend
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              _buildDriverSeat(state.getSeat(0, 0), rowHeight),
                              SizedBox(width: 45.w),
                              Expanded(child: _buildSeatLegend()),
                            ],
                          ),
                        ),

                        SizedBox(height: 4.h),

                        // Seats Table
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 15.w),
                            child: Table(
                              defaultColumnWidth: const FlexColumnWidth(),
                              children: List.generate(state.rows, (row) {
                                return TableRow(
                                  children: List.generate(state.cols, (col) {
                                    final seat = state.getSeat(row, col);

                                    if (seat == null ||
                                        seat.status == SeatStatus.empty ||
                                        (seat.row == 0 &&
                                            seat.col == 0 &&
                                            seat.status == SeatStatus.driver)) {
                                      return const SizedBox.shrink();
                                    }

                                    Color seatColor;
                                    IconData seatIcon;
                                    Color textColor;

                                    switch (seat.status) {
                                      case SeatStatus.available:
                                        seatColor = AppColors.secondary;
                                        seatIcon = Icons.event_seat_outlined;
                                        textColor = AppColors.accent;
                                        break;
                                      case SeatStatus.booked:
                                        seatColor = AppColors.gray;
                                        seatIcon = Icons.event_seat_rounded;
                                        textColor = AppColors.white;
                                        break;
                                      case SeatStatus.selected:
                                        seatColor = AppColors.primary;
                                        seatIcon = Icons.chair_rounded;
                                        textColor = AppColors.white;
                                        break;
                                      case SeatStatus.driver:
                                        seatColor = AppColors.accent;
                                        seatIcon =
                                            Icons.airline_seat_recline_normal;
                                        textColor = AppColors.white;
                                        break;
                                      case SeatStatus.empty:
                                        return const SizedBox.shrink();
                                    }

                                    return Padding(
                                      padding: EdgeInsets.all(2.w),
                                      child: GestureDetector(
                                        onTap: () {
                                          if (seat.status ==
                                                  SeatStatus.available ||
                                              seat.status ==
                                                  SeatStatus.selected) {
                                            context
                                                .read<SeatLayoutBloc>()
                                                .add(
                                                  ToggleSeatSelectionEvent(
                                                    row: seat.row,
                                                    col: seat.col,
                                                  ),
                                                );
                                          }
                                        },
                                        child: Container(
                                          width: 63.w,
                                          height: rowHeight,
                                          decoration: BoxDecoration(
                                            color: seatColor,
                                            borderRadius:
                                                BorderRadius.circular(12.r),
                                            border: seat.status ==
                                                    SeatStatus.available
                                                ? Border.all(
                                                    color: AppColors.gray,
                                                    width: 1.w)
                                                : null,
                                            boxShadow: [
                                              if (seat.status ==
                                                  SeatStatus.selected)
                                                BoxShadow(
                                                  color: AppColors.primary
                                                      .withValues(alpha: 0.5),
                                                  blurRadius: 6.r,
                                                  spreadRadius: 1.r,
                                                ),
                                            ],
                                          ),
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Icon(seatIcon,
                                                  color: textColor, size: 28.w),
                                              SizedBox(height: 4.h),
                                              Text(
                                                seat.seatNumber.toString(),
                                                style: TextStyle(
                                                  color: textColor,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 12.sp,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  }),
                                );
                              }),
                            ),
                          ),
                        ),

                        // Bottom Button
                        Padding(
                          padding: EdgeInsets.fromLTRB(15.w, 8.h, 15.w, 7.h),
                          child:
                              _buildBottomSummary(context, state.selectedSeats),
                        ),
                      ],
                    );
                  },
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }

  Widget _buildDriverSeat(Seat? driverSeat, double seatHeight) {
    return Container(
      width: 63.w,
      height: seatHeight,
      decoration: BoxDecoration(
        color: AppColors.accent,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.airline_seat_recline_normal,
              color: AppColors.white, size: 28.w),
          SizedBox(height: 4.h),
          Text(
            'السائق',
            style: TextStyle(
              color: AppColors.white,
              fontWeight: FontWeight.bold,
              fontSize: 12.sp,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSeatLegend() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _legendItem(AppColors.secondary, 'متاح'),
        SizedBox(width: 10.w),
        _legendItem(AppColors.primary, 'مختار'),
        SizedBox(width: 10.w),
        _legendItem(AppColors.gray, 'محجوز'),
        SizedBox(width: 10.w),
        _legendItem(AppColors.accent, 'سائق'),
      ],
    );
  }

  Widget _legendItem(Color color, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 20.w,
          height: 20.w,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4.r),
          ),
        ),
        SizedBox(width: 5.w),
        Text(label,
            style: TextStyle(color: AppColors.accent, fontSize: 14.sp)),
      ],
    );
  }

  Widget _buildBottomSummary(BuildContext context, List<Seat> selectedSeats) {
    return AppButton(
      text: 'تابع الدفع',
      onPressed: selectedSeats.isEmpty
          ? null
          : () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => PassengerInfoPage()),
              );
            },
      width: double.infinity,
      height: 45.h,
      borderRadius: 12.r,
      textColor: AppColors.white,
    );
  }
}
