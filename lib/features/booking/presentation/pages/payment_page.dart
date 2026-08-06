import 'package:busapp/core/utils/app_colors.dart';
import 'package:busapp/features/booking/data/models/seat_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PaymentConfirmationPage extends StatelessWidget {
  final String fromLocation = 'دمشق';
  final String toLocation = 'حلب';
  final String tripTime = '10:00 صباحاً - 1:30 ظهراً';
  final double baseSeatPrice = 15.0;
  final List<Seat> staticSelectedSeats = const [
    Seat(id: 'S-1-2', row: 1, col: 2, seatNumber: 3),
    Seat(id: 'S-1-3', row: 1, col: 3, seatNumber: 4),
  ];

  const PaymentConfirmationPage({super.key});

  double get totalPrice => staticSelectedSeats.length * baseSeatPrice;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.secondary,
        appBar: AppBar(
          backgroundColor: AppColors.secondary,
          elevation: 0,
          centerTitle: true,
          title: Text(
            'تأكيد الدفع',
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 22.sp,
            ),
          ),
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.black, size: 30.sp),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: 10.h),

            // Booking Details Title
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 18.w),
              child: Text(
                'تفاصيل الحجز',
                style: TextStyle(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.accent,
                ),
              ),
            ),
            SizedBox(height: 14.h),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 18.w),
              child: _buildFromToWithRecommendations(fromLocation, toLocation),
            ),
            SizedBox(height: 18.h),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 18.w),
              child: _buildDetailsCard(context),
            ),
            SizedBox(height: 18.h),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 18.w),
              child: Text(
                'اختر طريقة الدفع',
                style: TextStyle(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.accent,
                ),
              ),
            ),
            SizedBox(height: 14.h),

            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 18.w),
                child: Column(
                  children: [
                    _buildPaymentOption(
                      'شام كاش',
                      'assets/images/sham.png',
                      onTap: () => _handlePayment(context),
                    ),
                    SizedBox(height: 12.h),
                    _buildPaymentOption(
                      'بنك البركة',
                      'assets/images/braka.png',
                      onTap: () => _handlePayment(context),
                    ),
                    SizedBox(height: 22.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFromToWithRecommendations(String from, String to) {
    return Container(
        padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(40.r),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 21.w,
                child: Column(
                  children: [
                    Container(
                      width: 23.r,
                      height: 23.r,
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.primary,
                          width: 4.2.r,
                        ),
                      ),
                    ),
                    Container(
                      width: 2.2.w,
                      color: AppColors.primary,
                      height: 52.h,
                      margin: EdgeInsets.symmetric(vertical: 3.h),
                    ),
                    Container(
                      width: 23.r,
                      height: 23.r,
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.primary,
                          width: 2.2.r,
                        ),
                      ),
                      child: Container(
                        width: 20.r,
                        height: 20.r,
                        margin: EdgeInsets.all(3.5.w),
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 11.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('من',
                        style: TextStyle(
                            color: Colors.grey.shade600, fontSize: 14.sp)),
                    SizedBox(height: 3.h),
                    Text(
                      from,
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 16.sp,
                      ),
                    ),
                    SizedBox(height: 18.h),
                    Text('إلى',
                        style: TextStyle(
                            color: Colors.grey.shade600, fontSize: 14.sp)),
                    SizedBox(height: 3.h),
                    Text(
                      to,
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 16.sp,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Divider(height: 22.h, color: AppColors.gray.withValues(alpha: 0.3)),
          Text(
            'نصائح سريعة:',
            style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.accent),
          ),
          SizedBox(height: 6.h),
          _buildInfoPoint('تأكد من التفاصيل قبل الدفع.', iconSize: 18.w),
          _buildInfoPoint('احضر مبكراً 30 دقيقة.', iconSize: 18.w),
        ],
      ),
    );
  }

  Widget _buildDetailsCard(BuildContext context) {
    return Container(
       padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(40.r),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildDetailRow('وقت الرحلة:', tripTime, Icons.access_time),
          Divider(height: 18.h, color: AppColors.gray.withValues(alpha: 0.3)),
          _buildDetailRow(
            'عدد المقاعد:',
            '${staticSelectedSeats.length} مقاعد',
            Icons.event_seat,
            valueColor: AppColors.primary,
          ),
          Divider(height: 18.h, color: AppColors.gray.withValues(alpha: 0.3)),
          _buildDetailRow(
            'أرقام المقاعد:',
            staticSelectedSeats.isEmpty
                ? 'لم يتم اختيار مقاعد'
                : staticSelectedSeats.map((s) => s.seatNumber).join(', '),
            Icons.confirmation_number,
          ),
          Divider(height: 18.h, color: AppColors.gray.withValues(alpha: 0.3)),
          _buildDetailRow(
            'المبلغ الكلي:',
            '${totalPrice.toStringAsFixed(2)} ل.س',
            Icons.monetization_on,
            valueColor: AppColors.accent,
            isBold: true,
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, IconData icon,
      {Color? valueColor, bool isBold = false}) {
    return Row(
      children: [
        Icon(icon, color: AppColors.gray, size: 22.w),
        SizedBox(width: 10.w),
        Text(label,
            style: TextStyle(fontSize: 16.sp, color: AppColors.accent)),
        const Spacer(),
        Text(
          value,
          style: TextStyle(
            fontSize: 15.sp,
            color: valueColor ?? AppColors.accent,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentOption(String title, String imagePath,
      {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(40.r),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
        child: Row(
          children: [
            Image.asset(
              imagePath,
              width: 70.w,
              height: 40.h,
              fit: BoxFit.contain,
            ),
            SizedBox(width: 14.w),
            Text(
              title,
              style: TextStyle(
                fontSize: 17.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.accent,
              ),
            ),
            const Spacer(),
            Icon(Icons.arrow_forward_ios, color: AppColors.gray, size: 18.w),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoPoint(String text, {double iconSize = 22}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 3.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.check_circle_outline,
              color: AppColors.primary, size: iconSize),
          SizedBox(width: 8.w),
          Expanded(
            child: Text(
              text,
              style: TextStyle(fontSize: 15.sp, color: AppColors.accent),
            ),
          ),
        ],
      ),
    );
  }

  void _handlePayment(BuildContext context) {
    if (staticSelectedSeats.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              'جارٍ معالجة الدفع لـ ${staticSelectedSeats.length} مقاعد بمبلغ ${totalPrice.toStringAsFixed(2)} ل.س'),
          backgroundColor: AppColors.primary,
        ),
      );
      Future.delayed(const Duration(seconds: 2), () {
        // Navigate to success page if needed
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('الرجاء اختيار مقعد واحد على الأقل للمتابعة.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}
