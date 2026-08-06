import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:busapp/core/utils/app_colors.dart';

class CustomDropdownFormField<T> extends StatefulWidget {
  final String hintText;
  final String? svgIconPath;
  final List<DropdownMenuItem<T>> items;
  final T? value;
  final ValueChanged<T?>? onChanged;
  final String? Function(T?)? validator;
  final Function(T?)? onSaved;

  const CustomDropdownFormField({
    super.key,
    required this.hintText,
    required this.items,
    this.value,
    this.onChanged,
    this.svgIconPath,
    this.validator,
    this.onSaved,
  });

  @override
  State<CustomDropdownFormField<T>> createState() =>
      _CustomDropdownFormFieldState<T>();
}

class _CustomDropdownFormFieldState<T>
    extends State<CustomDropdownFormField<T>> {
  final GlobalKey<FormFieldState> _fieldKey = GlobalKey<FormFieldState>();
  bool _hasError = false;

  void _updateError() {
    setState(() {
      _hasError = _fieldKey.currentState?.errorText != null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      height: _hasError ? 65.h : 50.h,
      child: DropdownButtonFormField<T>(
        key: _fieldKey,
        initialValue: widget.value,
        items: widget.items,
        onChanged: (val) {
          widget.onChanged?.call(val);
          _updateError();
        },
        onSaved: widget.onSaved,
        validator: (value) {
          final error = widget.validator?.call(value);
          WidgetsBinding.instance.addPostFrameCallback((_) => _updateError());
          return error;
        },
        decoration: InputDecoration(
          hintText: widget.hintText,
          hintStyle: TextStyle(
            color: AppColors.gray,
            fontSize: 18.sp,
          ),
          contentPadding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 12.h),
          prefixIcon: widget.svgIconPath != null
              ? Padding(
                  padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 12.h),
                  child: SvgPicture.asset(
                    widget.svgIconPath!,
                    height: 22.h,
                    width: 22.w,
                    colorFilter: ColorFilter.mode(
                      _hasError ? AppColors.error : AppColors.gray,
                      BlendMode.srcIn,
                    ),
                  ),
                )
              : null,
          prefixIconConstraints: BoxConstraints(
            minWidth: 40.w,
            minHeight: 40.h,
          ),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25.r),
            borderSide: BorderSide(color: AppColors.gray, width: 0.8.w),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25.r),
            borderSide: BorderSide(color: AppColors.gray, width: 0.8.w),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25.r),
            borderSide: BorderSide(color: AppColors.primary, width: 0.8.w),
          ),
          errorStyle: TextStyle(
            fontSize: 12.sp,
            color: AppColors.error,
            height: 1.2,
          ),
        ),
        icon: Icon(
          Icons.keyboard_arrow_down_rounded,
          color: _hasError ? AppColors.error : AppColors.gray,
        ),
        style: TextStyle(
          fontSize: 18.sp,
          color: AppColors.accent,
        ),
        borderRadius: BorderRadius.circular(25.r),
        dropdownColor: Colors.white,
        alignment: Alignment.centerRight,
      ),
    );
  }
}
