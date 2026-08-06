// lib/features/company/presentation/screens/city_selection_screen.dart

import 'package:busapp/core/utils/app_colors.dart';
import 'package:busapp/core/widgets/app_button.dart'; // استيراد AppButton
import 'package:busapp/features/company/data/models/city_model.dart';
import 'package:busapp/features/company/presentation/pages/company_booking_page.dart';
import 'package:busapp/features/company/presentation/widgets/city_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';

class CitySelectionScreen extends StatefulWidget {
  final String companyName;
  final String title;
  final String? companyLogoUrl; // يمكن أن يكون null إذا لم يكن هناك شعار

  const CitySelectionScreen({
    super.key,
    required this.companyName,
    required this.title,
    this.companyLogoUrl, // جعل الشعار اختياريًا
  });

  @override
  State<CitySelectionScreen> createState() => _CitySelectionScreenState();
}

class _CitySelectionScreenState extends State<CitySelectionScreen> {
  String? currentCity;
  String? destinationCity;
  final TextEditingController _searchController = TextEditingController();
  List<City> _filteredCities = [];

  final List<City> _cities = [
    City(
        name: "دمشق",
        imageUrl:
            "assets/images/governments/1.jpg"),
    City(
        name: "حلب",
        imageUrl:
             "assets/images/governments/2.jpg"),
    City(
        name: "حمص",
        imageUrl:
             "assets/images/governments/3.jpg"),
    City(
        name: "حماة",
        imageUrl:
             "assets/images/governments/4.jpg"),
    City(
        name: "اللاذقية",
        imageUrl:
             "assets/images/governments/6.jpg"),
    City(
        name: "طرطوس",
        imageUrl:
             "assets/images/governments/5.jpg"),
    City(
        name: "دير الزور",
        imageUrl:
            "https://upload.wikimedia.org/wikipedia/commons/1/13/Deir_ez-Zor_Suspension_Bridge_2009.jpg"),
    City(
        name: "الرقة",
        imageUrl:
            "https://upload.wikimedia.org/wikipedia/commons/d/d4/Raqqa_Baghdad_Gate_in_2010.jpg"),
    City(
        name: "الحسكة",
        imageUrl:
            "https://upload.wikimedia.org/wikipedia/commons/9/91/Tell_Halaf_palace_entrance_reconstruction.jpg"),
    City(
        name: "درعا",
        imageUrl:
            "https://upload.wikimedia.org/wikipedia/commons/a/af/Mosque_in_Busra_esh-Sham.jpg"),
    City(
        name: "السويداء",
        imageUrl:
            "https://upload.wikimedia.org/wikipedia/commons/8/8f/Kanawat_ruins.jpg"),
    City(
        name: "القنيطرة",
        imageUrl:
            "https://upload.wikimedia.org/wikipedia/commons/9/94/Quneitra_2018.jpg"),
    City(
        name: "إدلب",
        imageUrl:
            "https://upload.wikimedia.org/wikipedia/commons/f/f8/Dead_Cities_-_Serjilla.jpg"),
    City(
        name: "ريف دمشق",
        imageUrl:
            "https://upload.wikimedia.org/wikipedia/commons/6/67/Maaloula_valley.jpg"),
  ];

  @override
  void initState() {
    super.initState();
    _filteredCities = _cities; // في البداية، اعرض كل المدن
    _searchController.addListener(_filterCities);
  }

  @override
  void dispose() {
    _searchController.removeListener(_filterCities);
    _searchController.dispose();
    super.dispose();
  }

  void _filterCities() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredCities = _cities.where((city) {
        return city.name.toLowerCase().contains(query);
      }).toList();
    });
  }

  void _onCitySelected(String cityName) {
    setState(() {
      if (currentCity == null) {
        currentCity = cityName;
       
      } else if (destinationCity == null && currentCity != cityName) {
        destinationCity = cityName;
       
      } else if (currentCity == cityName) {
        currentCity = null;
        destinationCity = null; // إعادة تعيين الوجهة أيضًا
       
      } else if (destinationCity == cityName) {
        destinationCity = null;
       
      }
    });
  }

  void _navigateToFlightsScreen() {
    if (currentCity != null && destinationCity != null) {
       Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => CompanyTripsPage()),
);
                    
                  
                
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('الرجاء اختيار نقطة الانطلاق والوجهة.'),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  void _resetSelection() {
    setState(() {
      currentCity = null;
      destinationCity = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    // تحديد نص العنوان بناءً على حالة الاختيار
    String currentTitle = currentCity == null
        ? widget.title
        : destinationCity == null
            ? "اختر وجهتك للسفر"
            : "تم اختيار $currentCity إلى $destinationCity";

    return Scaffold(
      backgroundColor: AppColors.secondary, // لون الخلفية
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverAppBar(
                backgroundColor: AppColors.secondary,
                expandedHeight: 150.h, // ارتفاع مناسب
                pinned: true, // يبقى الـ AppBar مرئيًا دائمًا
                elevation: 0,
                flexibleSpace: FlexibleSpaceBar(
                  centerTitle: true,
                  background: Container(
                    color: AppColors.secondary,
                    padding: EdgeInsets.only(top: 50.h),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (widget.companyLogoUrl != null)
                          CircleAvatar(
                            radius: 40.r,
                            backgroundColor: AppColors.white,
                            child: ClipOval(
                              child: CachedNetworkImage(
                                imageUrl: widget.companyLogoUrl!,
                                fit: BoxFit.cover,
                                width: 80.w,
                                height: 80.h,
                                placeholder: (context, url) =>
                                    CircularProgressIndicator(color: AppColors.primary),
                                errorWidget: (context, url, error) =>
                                    Icon(Icons.error, color: AppColors.error, size: 30.sp),
                              ),
                            ),
                          ),
                        SizedBox(height: 8.h),
                        Text(
                          widget.companyName,
                          style: TextStyle(
                            fontSize: 25.sp,
                            fontWeight: FontWeight.bold,
                            color: AppColors.accent,
                          ),
                        ),
                         SizedBox(height: 10.h),
                      ],
                    ),
                  ),
                  title: Text(
                    currentTitle,
                    style: TextStyle(
                      fontSize: 16.sp,
                      // fontWeight: FontWeight.bold,
                      color: AppColors.accent.withValues(alpha: 0.7),
                    ),
                  ),
                ),
                leading: IconButton(
                  icon: Icon(Icons.arrow_back, color: AppColors.accent, size: 28.sp),
                  onPressed: () {
                    if (currentCity != null && destinationCity != null) {
                      _resetSelection();
                    } else if (currentCity != null) {
                      setState(() {
                        currentCity = null;
                      });
                    } else {
                      Navigator.of(context).pop();
                    }
                  },
                ),
              ),
              SliverToBoxAdapter(
                child: Container(
                  padding: EdgeInsets.all(20.w),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(30.r)),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.gray.withValues(alpha: 0.2),
                        blurRadius: 10,
                        spreadRadius: 3,
                        offset: const Offset(0, -5),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // شريط البحث
                      TextField(
                        controller: _searchController,
                        decoration: InputDecoration(
                          hintText: "ابحث عن مدينة...",
                          hintStyle: TextStyle(color: AppColors.gray),
                          prefixIcon: Icon(Icons.search, color: AppColors.gray),
                          filled: true,
                          fillColor: AppColors.secondary.withValues(alpha: 0.3), // لون خلفية حقل البحث
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15.r),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding:
                              EdgeInsets.symmetric(vertical: 10.h, horizontal: 15.w),
                        ),
                        style: TextStyle(fontSize: 16.sp, color: AppColors.accent),
                      ),
                      SizedBox(height: 20.h),

                      // عرض المدن المختارة بالتصميم الجديد
                      if (currentCity != null || destinationCity != null)
                        Padding(
                          padding: EdgeInsets.only(bottom: 10.h),
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
                            decoration: BoxDecoration(
                              color: AppColors.secondary.withValues(alpha: 0.3), // خلفية خفيفة لمربع الاختيار
                              borderRadius: BorderRadius.circular(15.r),
                            ),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      width: 19.w,
                                      child: Column(
                                        children: [
                                          // النقطة الأولى
                                          Container(
                                            width: 21.r,
                                            height: 21.r,
                                            decoration: BoxDecoration(
                                              color: AppColors.white,
                                              shape: BoxShape.circle,
                                              border: Border.all(
                                                color: AppColors.primary, // استخدام لونك الأساسي
                                                width: 3.8.r,
                                              ),
                                            ),
                                          ),
                                          // الخط الواصل
                                          Container(
                                            width: 2.w,
                                            color: AppColors.primary, // استخدام لونك الأساسي
                                            height: 58.h,
                                            margin: EdgeInsets.symmetric(vertical: 2.h),
                                          ),
                                          // النقطة الثانية
                                          Container(
                                            width: 21.r,
                                            height: 21.r,
                                            decoration: BoxDecoration(
                                              color: AppColors.white,
                                              shape: BoxShape.circle,
                                              border: Border.all(
                                                color: AppColors.primary, // استخدام لونك الأساسي
                                                width: 1.8.r,
                                              ),
                                            ),
                                            child: Container(
                                              width: 19.r,
                                              height: 19.r,
                                              margin: EdgeInsets.all(3.w),
                                              decoration: BoxDecoration(
                                                color: AppColors.primary, // استخدام لونك الأساسي
                                                shape: BoxShape.circle,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(width: 9.w),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'من',
                                            style: TextStyle(
                                              color: AppColors.gray, // استخدام لون الرمادي
                                              fontSize: 12.sp,
                                            ),
                                          ),
                                          SizedBox(height: 2.h),
                                          Text(
                                            currentCity ??
                                                "اختر نقطة الانطلاق", // يعرض المدينة أو نصًا افتراضيًا
                                            style: TextStyle(
                                              color: AppColors.accent, // لون النصوص الداكنة
                                              fontWeight: FontWeight.bold,
                                              fontSize: 14.sp,
                                            ),
                                            textAlign: TextAlign.start,
                                          ),
                                          SizedBox(height: 24.h), // مسافة بين "من" و "إلى"
                                          Text(
                                            'إلى',
                                            style: TextStyle(
                                              color: AppColors.gray, // استخدام لون الرمادي
                                              fontSize: 12.sp,
                                            ),
                                          ),
                                          SizedBox(height: 2.h),
                                          Text(
                                            destinationCity ??
                                                "اختر الوجهة", // يعرض المدينة أو نصًا افتراضيًا
                                            style: TextStyle(
                                              color: AppColors.accent, // لون النصوص الداكنة
                                              fontWeight: FontWeight.w600, // يمكن أن يكون bold أو w600
                                              fontSize: 14.sp,
                                            ),
                                            textAlign: TextAlign.start,
                                          ),
                                        ],
                                      ),
                                    ),
                                    // زر إلغاء الاختيار
                                    if (currentCity != null || destinationCity != null)
                                      IconButton(
                                        icon: Icon(Icons.close, color: AppColors.accent, size: 24.sp),
                                        onPressed: _resetSelection,
                                      ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),

                      // شبكة عرض المحافظات (GridView)
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3, // عمودين لعرض أكبر للصور
                          crossAxisSpacing: 15.w,
                          mainAxisSpacing: 20.h,
                          childAspectRatio: 0.9, // نسبة العرض للارتفاع
                        ),
                        itemCount: _filteredCities.length,
                        itemBuilder: (context, index) {
                          final city = _filteredCities[index];
                          final bool isCitySelected =
                              city.name == currentCity || city.name == destinationCity;
                          return CityCard(
                            cityName: city.name,
                            imageUrl: city.imageUrl,
                            onTap: () => _onCitySelected(city.name),
                            isSelected: isCitySelected, // تمرير حالة الاختيار
                          );
                        },
                      ),
                      // مسافة إضافية في الأسفل لتجنب تداخل الزر الثابت مع آخر عناصر القائمة
                      SizedBox(height: 80.h),
                    ],
                  ),
                ),
              ),
            ],
          ),
          // الزر الثابت في الأسفل
          Positioned(
            bottom: 20.h,
            left: 0,
            right: 0,
            child: AnimatedOpacity(
              opacity: (currentCity != null && destinationCity != null) ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 500),
              child: Center(
                child: AppButton( // استخدام AppButton
                  text: "عرض رحلات الشركة",
                  onPressed: (currentCity != null && destinationCity != null)
                      ? _navigateToFlightsScreen
                      : null, // تعطيل الزر إذا لم يتم اختيار المدن
                  width: 250.w,
                  height: 55.h,
                  fontSize: 17.sp,
                  borderRadius: 30.r,
                  // backgroundColor: AppColors.primary,
                  textColor: AppColors.white,
                  isEnabled: (currentCity != null && destinationCity != null), // التحكم في تفعيل الزر
                  // يمكن إضافة محتوى أيقونة هنا إذا أردت، لكن AppButton لا يدعمها مباشرة بهذا الشكل
                  // يمكن تعديل AppButton لدعم iconData
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}