import 'package:busapp/core/utils/app_colors.dart';
import 'package:busapp/features/mybooking/presentation/widgets/booking_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MyBookingPage extends StatelessWidget {
  const MyBookingPage({super.key});

  @override
  Widget build(BuildContext context) {
   final List<Map<String, dynamic>> bookings = [
  {
    'image':
        'assets/images/1.jpg', // حافلة حديثة
    'date': '15/9/2025',
    'time': '12:45 م',
    'from': 'حماة - جنوب الملعب',
    'to': 'دمشق - سوق الحميدية',
    'price': '50.000 ل.س',
  },
  {
    'image':
        'assets/images/3.jpg', // حافلة صغيرة
    'date': '15/9/2025',
    'time': '12:45 م',
    'from': 'حماة - جنوب الملعب',
    'to': 'دمشق - سوق الحميدية',
    'price': '50.000 ل.س',
  },
  {
    'image':
       'assets/images/4.png', // باص كلاسيكي
    'date': '15/9/2025',
    'time': '12:45 م',
    'from': 'حماة - جنوب الملعب',
    'to': 'دمشق - سوق الحميدية',
    'price': '50.000 ل.س',
  },
];

    return 
     Padding(
      padding: EdgeInsets.all(15.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 50.h,),
            Padding(
              padding:  EdgeInsets.symmetric(horizontal:10.w),
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  "حجوزاتي",
                  style: TextStyle(
                    fontSize: 25.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.accent,
                  ),
                ),
              ),
            ),
              // SizedBox(height: 20.h),
            Expanded(
              child: SizedBox(
                height:400.h,
                child: ListView.builder(
                  itemCount: bookings.length,
                  itemBuilder: (context, index) {
                    return BookingCard(
                      textButton: 'تم الانطلاق',
                      imageUrl: bookings[index]['image'],
                      date: bookings[index]['date'],
                      time: bookings[index]['time'],
                      from: bookings[index]['from'],
                      to: bookings[index]['to'],
                      price: bookings[index]['price'],
                    );
                  },
                ),
              ),
            ),
          ],
        ));
      
  }
}
