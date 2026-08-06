import 'package:busapp/core/utils/app_colors.dart';
import 'package:busapp/features/company/presentation/pages/city_selection_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomePage> {
  int currentIndex = 0;

  void onNavTap(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
  final companies = [
  {
    "name": "الأهلية",
    "image":
        "assets/images/1.jpg", // حافلة حديثة
  },
  {
    "name": "طروادة",
    "image":
        "assets/images/3.jpg", // حافلة صغيرة
  },
  {
    "name": "السراج",
    "image":
       "assets/images/2.jpg", // حافلة كلاسيكية
  },
  {
    "name": "زريق",
    "image":
        "assets/images/4.png", // باص نقل عام
  },
];


    return Directionality(
      textDirection: TextDirection.rtl, // ✅ Ensure Arabic direction
      child:  SafeArea(
          child: Padding(
           padding: EdgeInsets.all(15.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                 SizedBox(height: 20.h),
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                     const CircleAvatar(
                      radius: 25,
                      backgroundImage: NetworkImage(
                        "https://randomuser.me/api/portraits/men/1.jpg",
                      ),
                    ),
                    SizedBox(width: 10.w,),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "أهلاً , فهد !",
                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.bold,
                            color: AppColors.accent,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          "قم بحجز رحلتك الآن",
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: AppColors.accent,
                          ),
                        ),
                      ],
                    ),
                   
                  ],
                ),
                 SizedBox(height: 10.h),
                Container(height: 0.5.h,width:double.infinity,color: AppColors.accent,),
                SizedBox(height: 25.h),

                // BusApp card
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(30.w),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(15.r),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                             
                      
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "BusApp",
                            style: TextStyle(
                              fontSize: 20.sp,
                              fontWeight: FontWeight.bold,
                              color: AppColors.white,
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            "خدماتنا متاحة دائماً\n24 ساعة",
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.white,
                            ),
                          ),
                        ],
                      ),
                       SizedBox(
           height:40.h,
           child: Image.asset(
             "assets/images/logo.png",

           ),
         ),
                    ],
                  ),
                ),

                SizedBox(height: 25.h),

                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    "كل الشركات",
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.accent,
                    ),
                  ),
                ),
                SizedBox(height: 15.h),

                // Companies row
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: companies.map((company) {
                      return Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10.w),
                        child: InkWell(
                          onTap:(){
                             Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => CitySelectionScreen(companyName:company["name"]!,title:'اختر موقعك الحالي',)),
);
                          },
                          child: Column(
                            children: [
                             ClipOval(
  child: Image.asset(
    company["image"]!, // your local image path
    width: 70.w,
    height: 70.w,
    fit: BoxFit.cover,
  ),
),

                              SizedBox(height: 8.h),
                              Text(
                                company["name"]!,
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.accent,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),

                const Spacer(),

              ],
            ),
          ),
        ),
      );
    
}
}