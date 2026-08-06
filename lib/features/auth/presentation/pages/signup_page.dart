import 'package:busapp/core/utils/app_colors.dart';
import 'package:busapp/core/widgets/app_button.dart';
import 'package:busapp/core/widgets/app_drop_down.dart';
import 'package:busapp/core/widgets/app_text_form_field.dart';
import 'package:busapp/features/auth/presentation/bloc/sign_up_bloc.dart';
import 'package:busapp/features/auth/presentation/pages/otp_verfication_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  late RegisterBloc bloc;

  final List<String> governorates = [
    "دمشق", "ريف دمشق", "حلب", "حمص", "اللاذقية", "طرطوس", "حماة",
    "درعا", "دير الزور", "الرقة", "الحسكة", "إدلب", "السويداء", "القنيطرة",
  ];

  @override
  void initState() {
    super.initState();
    bloc = RegisterBloc();
    bloc.stream.listen((state) {
      setState(() {}); // لتحديث الواجهة كل ما تتغير الحالة
    });
  }

  @override
  void dispose() {
    bloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = bloc.state;

    return Scaffold(
      // backgroundColor: const Color(0xFFD2E8F2),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 25.w, vertical: 30.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 40.h),
              Text(
                "قم بإنشاء حساب خاص بك لتتمكن من\nالاستفادة من خدماتنا المميزة",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20.sp,
                  color: Colors.black87,
                  fontWeight: FontWeight.bold,
                  height: 1.4,
                ),
              ),
              SizedBox(height: 60.h),

              /// الاسم
              Align(
                alignment: Alignment.centerRight,
                child: Text("الاسم",
                    style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87)),
              ),
              SizedBox(height: 10.h),
              CustomTextFormField(
                hintText: 'ادخل الاسم الثلاثي',
                svgIconPath: 'assets/svg/name.svg',
                onChanged: (v) => bloc.add(NameChanged(v)),
                validator: (_) => state.isNameValid
                    ? null
                    : 'الرجاء إدخال الاسم الكامل على الأقل مؤلف من كلمتين',
              ),

              SizedBox(height: 25.h),

              /// رقم الهاتف
              Align(
                alignment: Alignment.centerRight,
                child: Text("رقم الهاتف",
                    style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87)),
              ),
              SizedBox(height: 10.h),
              CustomTextFormField(
                hintText: 'ادخل رقم الهاتف',
                svgIconPath: 'assets/svg/phone.svg',
                keyboardType: TextInputType.phone,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(9),
                ],
                onChanged: (v) => bloc.add(PhoneChanged(v)),
                validator: (_) => state.isPhoneValid
                    ? null
                    : 'رقم الهاتف يجب أن يتكون من 9 أرقام',
              ),

              SizedBox(height: 25.h),

              /// المحافظة
              Align(
                alignment: Alignment.centerRight,
                child: Text("المحافظة",
                    style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87)),
              ),
              SizedBox(height: 10.h),
              CustomDropdownFormField<String>(
                hintText: 'اختر المحافظة',
                svgIconPath: 'assets/svg/location.svg',
                value: state.selectedGovernorate,
                items: governorates
                    .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                    .toList(),
                onChanged: (v) => bloc.add(GovernorateChanged(v)),
                validator: (v) =>
                    v == null ? 'الرجاء اختيار المحافظة' : null,
              ),

              SizedBox(height: 20.h),

              /// الشروط
              Row(
                children: [
                  Transform.scale(
                    scale: 0.9,
                    child: Checkbox(
                      value: state.isChecked,
                      activeColor: AppColors.primary,
                      onChanged: (v) =>
                          bloc.add(CheckboxToggled(v ?? false)),
                    ),
                  ),
                  Text(
                    "هل أنت موافق على شروط وأحكام التطبيق ؟",
                    style: TextStyle(fontSize: 14.sp, color: Colors.black87),
                  ),
                ],
              ),

              SizedBox(height: 40.h),

              /// زر التسجيل
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: SizedBox(
                  width: double.infinity,

                  child: AppButton(
                    text: "إنشاء حساب",
                    fontSize: 18.sp,
                    isEnabled:state.isFormValid ,
                    onPressed: state.isFormValid
                        ? () {
                               Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => OtpVerificationPage()),
);

                            // تنفيذ التسجيل
                          }
                        :(){},
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
