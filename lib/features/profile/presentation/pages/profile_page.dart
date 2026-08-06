import 'package:busapp/core/widgets/app_button.dart';
import 'package:busapp/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        padding: EdgeInsets.all(12.w),
        child: Column(
          children: [
            SizedBox(height: 70.h),
            _buildCustomHeader(),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(height: 25.h),
                    _buildProfileHeaderCard(),
                    SizedBox(height: 25.h),
                    _buildSectionHeader(title: 'عام'),
                    SizedBox(height: 8.h),
                    _buildGeneralSection(),
                    SizedBox(height: 25.h),
                    _buildSectionHeader(title: 'المساعدة والدعم'),
                    SizedBox(height: 8.h),
                    _buildSupportSection(),
                    SizedBox(height: 30.h),
                    _buildLogoutButton(),
                    SizedBox(height: 15.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomHeader() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.w),
      child: Align(
        alignment: Alignment.centerRight,
        child: Text(
          "ملفي الشخصي",
          style: TextStyle(
            fontSize: 22.sp,
            fontWeight: FontWeight.bold,
            color: AppColors.accent,
          ),
        ),
      ),
    );
  }

  Widget _buildProfileHeaderCard() {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(40.r),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        textDirection: TextDirection.rtl,
        children: [
          CircleAvatar(
            radius: 36.r,
            backgroundColor: Colors.grey.shade200,
            backgroundImage: const CachedNetworkImageProvider(
              "https://randomuser.me/api/portraits/men/1.jpg",
            ),
          ),
          SizedBox(width: 12.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'فهد العجي',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.accent,
                ),
              ),
              SizedBox(height: 6.h),
              Text(
                'حماة - حي البياض',
                style: TextStyle(
                  fontSize: 14.sp,
                  color: AppColors.accent,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader({required String title}) {
    return Padding(
      padding: EdgeInsets.only(right: 16.w, bottom: 8.h),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 16.sp,
          fontWeight: FontWeight.bold,
          color: AppColors.accent,
        ),
        textAlign: TextAlign.right,
      ),
    );
  }

  Widget _buildGeneralSection() {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(40.r),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildListItem('تعديل معلومات ملفي الشخصي'),
          Divider(height: 1, color: AppColors.secondary),
          _buildListItem('تعديل الموقع'),
          Divider(height: 1, color: AppColors.secondary),
          _buildListItem('الروابط المفضلة'),
        ],
      ),
    );
  }

  Widget _buildSupportSection() {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(40.r),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: _buildListItem('الشروط والأحكام'),
    );
  }

  Widget _buildListItem(String title) {
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          textDirection: TextDirection.rtl,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 15.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.accent,
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              size: 18.r,
              color: AppColors.gray,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLogoutButton() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.w),
      child: AppButton(
        fontSize: 18.sp,
        text: 'تسجيل خروج',
        onPressed: () {},
      ),
    );
  }
}
