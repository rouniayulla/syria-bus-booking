import 'package:busapp/core/utils/app_colors.dart';
import 'package:busapp/features/booking/presentation/pages/select_seat_page.dart';
import 'package:busapp/features/mybooking/presentation/widgets/booking_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class CompanyTripsPage extends StatelessWidget {
const CompanyTripsPage({super.key});

@override
Widget build(BuildContext context) {
// Mock data
final trips = [
  {
    'date': '15/9/2025',
    'day': 'يوم الثلاثاء',
    'trips': [
      {
        'image': 'assets/images/1.jpg',
        'time': '7:00 ص',
        'from': 'حماة - جنوب الملعب',
        'to': 'دمشق - سوق الحميدية',
        'price': '50.000 ل.س للمقعد',
        'availableSeats': 12,
      },
      {
        'image': 'assets/images/1.jpg',
        'time': '7:00 ص',
        'from': 'حماة - جنوب الملعب',
        'to': 'دمشق - سوق الحميدية',
        'price': '50.000 ل.س للمقعد',
        'availableSeats': 5,
      },
      {
        'image': 'assets/images/1.jpg',
        'time': '02:45 م',
        'from': 'حماة - جنوب الملعب',
        'to': 'دمشق - سوق الحميدية',
        'price': '50.000 ل.س للمقعد',
        'availableSeats': 8,
      },
    ]
  },
  {
    'date': '16/9/2025',
    'day': 'يوم الأربعاء',
    'trips': [
      {
        'image': 'assets/images/1.jpg',
        'time': '7:00 ص',
        'from': 'حماة - جنوب الملعب',
        'to': 'دمشق - سوق الحميدية',
        'price': '50.000 ل.س للمقعد',
        'availableSeats': 10,
      },
      {
        'image': 'assets/images/1.jpg',
        'time': '7:00 ص',
        'from': 'حماة - جنوب الملعب',
        'to': 'دمشق - سوق الحميدية',
        'price': '50.000 ل.س للمقعد',
        'availableSeats': 7,
      },
      {
        'image': 'assets/images/1.jpg',
        'time': '02:45 م',
        'from': 'حماة - جنوب الملعب',
        'to': 'دمشق - سوق الحميدية',
        'price': '50.000 ل.س للمقعد',
        'availableSeats': 4,
      },
    ]
  },
];

return Scaffold(
  // backgroundColor: const Color(0xFFE3F2F9),
  appBar: AppBar(
    backgroundColor: AppColors.secondary,
    // elevation: 5,
    centerTitle: true,
    title: Text(
      'رحلات شركة الأهلية',
      style: TextStyle(
        color: Colors.black,
        fontWeight: FontWeight.bold,
        fontSize: 18.sp,
      ),
    ),
    leading:  Icon(Icons.arrow_back, color: Colors.black,size: 28.sp),
  ),
  body: SingleChildScrollView(
    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final dayData in trips) ...[
          SizedBox(height: 10.h),
          Padding(
            padding:  EdgeInsets.symmetric(horizontal:10.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'عرض الكل',
                  style: TextStyle(
                    color: AppColors.accent,
                    fontWeight: FontWeight.bold,
                    fontSize: 16.sp,
                  ),
                ),
                Text(
                  '${dayData['day']}  ${dayData['date']}',
                  style: TextStyle(
                    color: AppColors.accent,
                    fontWeight: FontWeight.bold,
                    fontSize: 16.sp,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 8.h),
          Column(
            children: [
              for (final trip in (dayData['trips'] as List))
                BookingCard(
                  textButton:'${ trip['availableSeats']} مقاعد الشاغرة',
                  imageUrl: trip['image'] ?? '',
                  onPressed:(){
                       Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => SeatSelectionPage()),
);
    
                  },
                  date: trip['date'] ?? dayData['date'] ?? '',
                  time: trip['time'] ?? '',
                  from: trip['from'] ?? '',
                  to: trip['to'] ?? '',
                  price: trip['price'] ?? '',
                ),
            ],
          ),
        ],
      ],
    ),
  ),
);

}
}
