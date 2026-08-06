import 'package:busapp/features/auth/presentation/widgets/main_auth_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class MainAuthPage extends StatelessWidget {
  const MainAuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
         Container(
          height:440.h,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/auth.jpg'),
          fit: BoxFit.cover,
        ),
      ),
    ),
    Padding(
      padding:  EdgeInsets.only(top:400.h),
      child: MainAuthContent(),
    )
         
        ],
      ),
    );
  }
}
