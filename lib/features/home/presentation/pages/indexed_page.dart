import 'package:busapp/core/widgets/app_bottom_nav.dart';
import 'package:busapp/features/home/presentation/pages/home_page.dart';
import 'package:busapp/features/mybooking/presentation/pages/my_booking_page.dart';
import 'package:busapp/features/profile/presentation/pages/profile_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class IndexedPage extends StatefulWidget {
  const IndexedPage({super.key});

  @override
  State<IndexedPage> createState() => _IndexedPageState();
}

class _IndexedPageState extends State<IndexedPage> {
  int currentIndex = 0;

  void onNavTap(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  final List<Widget> pages = const [
    HomePage(),
    MyBookingPage(),
  ProfilePage(),
    Center(child: Text("الإعدادات", style: TextStyle(fontSize: 20))),
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        // backgroundColor: Colors.white,
        body: Stack(
          children: [
            // صفحات التطبيق
            IndexedStack(
              index: currentIndex,
              children: pages,
            ),

            // BottomNav عائم فوق المحتوى
            Positioned(
              left: 20.w,
              right: 20.w,
              bottom: 10.h,
              child: Container(
                decoration: BoxDecoration(
                  // color: Colors.white.withOpacity(0.95),
                  borderRadius: BorderRadius.circular(25.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                padding: EdgeInsets.symmetric(vertical: 5.h),
                child: CustomBottomNav(
                  currentIndex: currentIndex,
                  onTap: onNavTap,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
