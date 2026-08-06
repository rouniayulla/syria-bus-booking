import 'package:busapp/core/utils/app_colors.dart';
import 'package:busapp/features/auth/presentation/pages/main_auth_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/widgets/app_button.dart';

class OnboardingContent extends StatelessWidget {
  const OnboardingContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding:  EdgeInsets.symmetric(vertical:20.h,horizontal:10.w),
          child: Text(
            'أهلاً بك !',
            style: TextStyle(
              fontSize: 22.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.accent,
            ),
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'اختر شركتك المفضلة، قارن المواعيد\nوالأسعار، واحجز مقعدك بثوانٍ.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20.sp,
                color: AppColors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 20.h),
            SizedBox(
              width: double.infinity,
              child: AppButton(
                text: 'ابدأ',
                onPressed: () async {
                   await precacheImage(
    const AssetImage('assets/images/auth.jpg'),
    context,
  );
                  if (!context.mounted) return;
                  Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => MainAuthPage()),
);

                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}
