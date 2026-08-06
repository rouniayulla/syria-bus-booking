import 'package:busapp/core/widgets/app_button.dart';
import 'package:busapp/core/widgets/app_text_form_field.dart';
import 'package:busapp/features/booking/presentation/pages/payment_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PassengerInfoPage extends StatelessWidget {
  PassengerInfoPage({super.key});

  final TextEditingController nameController = TextEditingController();
  final TextEditingController idController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 25.w, vertical: 30.h),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 50.h),

                  // العنوان
                  Text(
                    "أدخل بيانات المسافر لإكمال الحجز",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 20.sp,
                      color: Colors.black87,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 40.h),

                  // الاسم الكامل
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      "الاسم الكامل",
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: Colors.black87,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(height: 10.h),
                  CustomTextFormField(
                    hintText: "ادخل الاسم الكامل",
                    svgIconPath: 'assets/svg/user.svg',
                    controller: nameController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'الرجاء إدخال الاسم الكامل';
                      }
                      return null;
                    },
                  ),

                  SizedBox(height: 20.h),

                  // رقم الهوية أو جواز السفر
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      "رقم الهوية / جواز السفر",
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: Colors.black87,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(height: 10.h),
                  CustomTextFormField(
                    hintText: "ادخل رقم الهوية أو جواز السفر",
                    svgIconPath: 'assets/svg/id_card.svg',
                    controller: idController,
                    keyboardType: TextInputType.text,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'الرجاء إدخال رقم الهوية';
                      }
                      return null;
                    },
                  ),

                  SizedBox(height: 20.h),

                  // رقم الهاتف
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
                  CustomTextFormField(
                    hintText: 'ادخل رقم الهاتف',
                    svgIconPath: 'assets/svg/phone.svg',
                    controller: phoneController,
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

                  SizedBox(height: 20.h),

                  // البريد الإلكتروني
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      "البريد الإلكتروني (اختياري)",
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: Colors.black87,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(height: 10.h),
                  CustomTextFormField(
                    hintText: 'ادخل البريد الإلكتروني',
                    svgIconPath: 'assets/svg/email.svg',
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value != null && value.isNotEmpty && !value.contains('@')) {
                        return 'الرجاء إدخال بريد إلكتروني صالح';
                      }
                      return null;
                    },
                  ),

                  SizedBox(height: 50.h),

                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: SizedBox(
                      width: double.infinity,
                      child: AppButton(
                        text: "الانتقال إلى الدفع",
                        fontSize: 18.sp,
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            // TODO: إرسال البيانات للحجز والانتقال للصفحة التالية
                            // مثال:
                             Navigator.push(context, MaterialPageRoute(builder: (_) =>
                              PaymentConfirmationPage()));
                          }
                        },
                      ),
                    ),
                  ),
                  SizedBox(height: 30.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
