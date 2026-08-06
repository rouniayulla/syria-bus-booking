import 'package:busapp/core/widgets/app_button.dart';
import 'package:busapp/core/widgets/app_text_form_field.dart';
import 'package:busapp/features/auth/presentation/pages/signup_page.dart';
import 'package:busapp/features/home/presentation/pages/indexed_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final TextEditingController phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: const Color(0xFFD2E8F2), // نفس لون الخلفية في الصورة
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 25.w, vertical: 30.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 100.h),

                // النص العلوي
                Text(
                  "قم بتسجيل الدخول لتتمكن من حجز رحلتك",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20.sp,
                    color: Colors.black87,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 70.h),

                // عنوان رقم الهاتف
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    "رقم الهاتف",
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: Colors.black87,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(height: 10.h),

                // حقل رقم الهاتف
                CustomTextFormField(
                  hintText: 'ادخل رقم الهاتف',
                  svgIconPath: 'assets/svg/phone.svg',
                  keyboardType: TextInputType.phone,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(9),
                  ],
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'الرجاء إدخال رقم الهاتف';
                    } else if (!value.startsWith('09')) {
                      return 'رقم الهاتف يجب أن يبدأ بـ 09';
                    } else if (value.length != 9) {
                      return 'رقم الهاتف يجب أن يكون 9 أرقام';
                    }
                    return null;
                  },
                ),

                SizedBox(height: 120.h),
 Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: SizedBox(
                  width: double.infinity,
                  child: AppButton(
                    text: "تسجيل الدخول",
                    fontSize:18.sp,
                    onPressed: () {
                      Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => IndexedPage()),
);
                    },
                  ),
                ),
              ),

              SizedBox(height: 25.h),
                // إنشاء حساب
                InkWell(
                  onTap:(){
                     Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => RegisterPage()),
);
                  },
                  child: Column(
                    children: [
                      Text(
                        "إنشاء حساب",
                        style: TextStyle(
                          fontSize: 15.sp,
                          color: Colors.black87,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 5.h),
                      Container(
                        height: 1.5.h,
                        width: 60.w,
                        color: Colors.black87,
                      ),
                    ],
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
