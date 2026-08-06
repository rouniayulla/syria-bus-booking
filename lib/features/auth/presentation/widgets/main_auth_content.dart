import 'package:busapp/core/utils/app_colors.dart';
import 'package:busapp/core/widgets/app_button.dart';
import 'package:busapp/features/auth/presentation/pages/login_page.dart';
import 'package:busapp/features/auth/presentation/pages/signup_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MainAuthContent extends StatelessWidget {
  const MainAuthContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
     width: double.infinity,
                  padding: EdgeInsets.symmetric(horizontal: 40.w),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(40.r)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 10,
                        offset: const Offset(0, -3),
                      ),
                    ],
                  ),
      child:Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
         Padding(
                 padding:  EdgeInsets.symmetric(horizontal:60.w,vertical:0),
                 child: Image.asset(
                   "assets/images/logo.png",

                 ),
               ),
          //  SizedBox(height:20.h,),
          Padding(
           padding:  EdgeInsets.symmetric(horizontal:10.w,vertical:0),
            child: Text(
               'منصة موحدة لحجز وإدارة رحلات النقل في سوريا',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22.sp,
                  color: AppColors.accent,
                  fontWeight: FontWeight.w600,
                ),
              ),
          ),
            // SizedBox(height:30.h,),
             Column(
               children: [
                 SizedBox(
                  width: double.infinity,
                  child: AppButton(
                    text: 'تسجيل الدخول',
                    onPressed: () {
                         Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => LoginPage()),
);

                    
                 
                    },
                  ),
                             ),
                             SizedBox(height:10.h,),
                 SizedBox(
                  width: double.infinity,
                  child: AppButton(
                    text: 'إنشاء حساب',
                    onPressed: () {
                       Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => RegisterPage()),
);
                     
                 
                    },
                  ),
                             ),
               ],
             ),
        ],

      ),
    );
  }
}