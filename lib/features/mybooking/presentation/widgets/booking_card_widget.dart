import 'package:busapp/core/widgets/app_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BookingCard extends StatelessWidget {
  final String imageUrl;
  final String date;
  final String time;
  final String from;
  final String to;
  final String price;
  final String textButton;
  final  Function()? onPressed;

  const BookingCard({
    super.key,
    required this.imageUrl,
    required this.date,
    required this.time,
    required this.from,
    required this.to,
    this.onPressed,
    required this.price,
    required this.textButton
  });

  Widget _buildBadge(Color color, double offset, {String? text}) {
    return Transform.translate(
      offset: Offset(-offset, 0),
      child: Container(
        width: 29.w,
        height: 29.w,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 1.8.w),
        ),
        child: text != null
            ? Center(
                child: Text(
                  text,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 11.sp,
                      fontWeight: FontWeight.bold),
                ),
              )
            : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 7.h, horizontal: 7.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14.r),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 9,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(11.w),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: Text(
                      'م $time ، $date',
                      style: TextStyle(
                        color: const Color(0xFFFFA000),
                        fontWeight: FontWeight.bold,
                        fontSize: 14.sp,
                      ),
                    ),
                  ),
                  SizedBox(height: 14.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 19.w,
                        child:
                         Column(
                          children: [
                            Container(
                              width: 21.r,
                              height: 21.r,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.blue,
                                  width: 3.8.r,
                                ),
                              ),
                            ),
                            Container(
                              width: 2.w,
                              color: Colors.blue,
                              height: 58.h,
                              margin: EdgeInsets.symmetric(vertical: 2.h),
                            ),
                            Container(
                              width: 21.r,
                              height: 21.r,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.blue,
                                  width: 1.8.r,
                                ),
                              ),
                              child: Container(
                                width: 19.r,
                                height: 19.r,
                                margin: EdgeInsets.all(3.w),
                                decoration: const BoxDecoration(
                                  color: Colors.blue,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 9.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'من',
                              style: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: 12.sp,
                              ),
                            ),
                            SizedBox(height: 2.h),
                            Text(
                              from,
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: 14.sp,
                              ),
                              textAlign: TextAlign.start,
                            ),
                            SizedBox(height: 24.h),
                            Text(
                              'إلى',
                              style: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: 12.sp,
                              ),
                            ),
                            SizedBox(height: 2.h),
                            Text(
                              to,
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: 14.sp,
                              ),
                              textAlign: TextAlign.start,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                
                
                
                  SizedBox(height: 14.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Stack(
                        alignment: AlignmentDirectional.centerStart,
                        children: [
                          _buildBadge(Colors.grey.shade300, 0),
                          _buildBadge(Colors.grey.shade400, 7.w),
                          _buildBadge(Colors.grey.shade500, 15.w, text: '+20'),
                        ],
                      ),
                      Padding(
                        padding: EdgeInsets.only(right: 29.w),
                        child: Text(
                          price,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15.sp,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(width: 14.w),
            Column(
              children: [
                Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                   ClipRRect(
  borderRadius: BorderRadius.circular(14.r),
  child: Image.asset(
    imageUrl, // e.g. "assets/images/company1.png"
    width: 128.w,
    height: 138.w,
    fit: BoxFit.cover,
    errorBuilder: (context, error, stackTrace) => const Icon(
      Icons.error,
      color: Colors.red,
    ),
  ),
),

                    Positioned(
                      bottom: 7.h,
                      child: Text(
                        'طروادة Tarwada',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 11.sp,
                          fontWeight: FontWeight.bold,
                          shadows: const [
                            Shadow(
                              color: Colors.black87,
                              blurRadius: 3,
                              offset: Offset(0, 1),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 19.h),
                AppButton(
                  text:textButton ,
                  fontSize: 14.sp,
                  onPressed: onPressed,
                  width: 128.w,
                  borderRadius: 14.r,
                  height: 39.h,
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
