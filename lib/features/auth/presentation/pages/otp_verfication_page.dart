import 'package:busapp/core/utils/app_colors.dart';
import 'package:busapp/core/widgets/app_button.dart';
import 'package:busapp/features/home/presentation/pages/indexed_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';

class OtpVerificationPage extends StatelessWidget {
  const OtpVerificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 25.w, vertical: 40.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 100.h),

                /// ---- العنوان ----
                Text(
                  "رمز التأكيد",
                  style: TextStyle(
                    fontSize: 22.sp,
                    color: Colors.black87,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 15.h),

                /// ---- الوصف ----
                Text(
                  "يرجى إدخال رمز OTP الذي تم إرساله للرقم\n+963******9639 عبر واتساب",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15.sp,
                    color: Colors.black87,
                    height: 1.6,
                  ),
                ),

                SizedBox(height: 70.h),

                /// ---- حقل OTP ----
                Directionality(
                  textDirection: TextDirection.ltr, // لإظهار الأرقام من اليسار لليمين
                  child: OtpTextField(
                    numberOfFields: 4,
                    borderColor: AppColors.accent,
                    enabledBorderColor:AppColors.primary ,
                    focusedBorderColor: AppColors.primary,
                    disabledBorderColor: AppColors.accent,
                      borderRadius: BorderRadius.circular(15.r),
                    fieldWidth: 60.w,
                    fieldHeight: 60.h,
                    margin: EdgeInsets.symmetric(horizontal: 8.w),
                    // borderRadius: BorderRadius.circular(20.r),
                    showFieldAsBox: true,
                    alignment: Alignment.center,
                    textStyle: TextStyle(fontSize: 22.sp,color:AppColors.accent ),
                    onCodeChanged: (String code) {},
                    onSubmit: (String verificationCode) {
                      // TODO: handle verification here
                    },
                  ),
                ),

                SizedBox(height: 40.h),

                /// ---- إعادة إرسال الرمز ----
                GestureDetector(
                  onTap: () {

                    // TODO: resend OTP
                  },
                  child: Text(
                    "إعادة إرسال الرمز",
                    style: TextStyle(
                      fontSize: 15.sp,
                      color: Colors.black87,
                      fontWeight: FontWeight.w600,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),

                SizedBox(height: 80.h),

                /// ---- زر التأكيد ----
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: SizedBox(
                    width: double.infinity,
                    child: AppButton(
                      text: "تأكيد",
                        fontSize: 18.sp,
                      onPressed: () {
                         Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => IndexedPage()),
);
                        // TODO: verify OTP
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
