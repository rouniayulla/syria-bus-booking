// lib/features/company/presentation/widgets/city_card_widget.dart

import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:busapp/core/utils/app_colors.dart'; // تأكد من المسار الصحيح

class CityCard extends StatelessWidget {
  final String cityName;
  final String imageUrl;
  final VoidCallback onTap;
  final bool isSelected; // جديد: لإظهار حالة الاختيار

  const CityCard({
    super.key,
    required this.cityName,
    required this.imageUrl,
    required this.onTap,
    this.isSelected = false, // القيمة الافتراضية
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            if (isSelected) // ظل بارز إذا كانت مختارة
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.4),
                blurRadius: 10,
                spreadRadius: 2,
              )
            else
              BoxShadow( // ظل خفيف عادي
                color: AppColors.gray.withValues(alpha: 0.1),
                blurRadius: 5,
                spreadRadius: 1,
                offset: const Offset(0, 2),
              ),
          ],
          border: isSelected
              ? Border.all(color: AppColors.primary, width: 2.w) // حدود برتقالية إذا كانت مختارة
              : null,
        ),
        child: Column(
          children: [
            Expanded(
              flex: 3,
              child: ClipRRect(
  borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
  child: Builder(
    builder: (context) {

      // Check if it's a network image or local asset
      final isNetwork = imageUrl.startsWith('http') || imageUrl.startsWith('https');
      if (isNetwork) {
        // Network image using CachedNetworkImage
        return CachedNetworkImage(
          imageUrl: imageUrl,
          fit: BoxFit.cover,
          width: double.infinity,
          placeholder: (context, url) => Center(
            child: CircularProgressIndicator(
              strokeWidth: 2.w,
              color: AppColors.primary,
            ),
          ),
          errorWidget: (context, url, error) => Icon(
            Icons.location_city,
            color: AppColors.gray,
            size: 40.sp,
          ),
        );
      } else {
       
        return Image.asset(
        imageUrl,
          fit: BoxFit.cover,
          width: double.infinity,
          
        );
      }
    },
  ),
)

            ),
            Expanded(
              flex: 1,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                child: Align(
                  alignment: Alignment.center,
                  child: Text(
                    cityName,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.accent,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}