import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:busapp/core/utils/app_colors.dart';

class CustomTextFormField extends StatefulWidget {
  final String hintText;
  final TextEditingController? controller;
  final TextInputType keyboardType;
  final String? svgIconPath;
  final bool obscureText;
  final TextInputAction textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final Function(String)? onChanged;
  final Function(String?)? onSaved;
  final String? Function(String?)? validator;

  const CustomTextFormField({
    super.key,
    required this.hintText,
    this.controller,
    this.keyboardType = TextInputType.text,
    this.svgIconPath,
    this.obscureText = false,
    this.textInputAction = TextInputAction.next,
    this.onChanged,
    this.onSaved,
    this.validator,
    this.inputFormatters,
  });

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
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
      height: _hasError ? 65.h : 50.h, // dynamic height
      child: TextFormField(
        key: _fieldKey,
        controller: widget.controller,
        keyboardType: widget.keyboardType,
        textAlign: TextAlign.right, // RTL alignment
        obscureText: widget.obscureText,
        textInputAction: widget.textInputAction,
        inputFormatters: widget.inputFormatters,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onChanged: (value) {
          widget.onChanged?.call(value);
          _updateError();
        },
        onSaved: widget.onSaved,
        validator: (value) {
          final error = widget.validator?.call(value);
          WidgetsBinding.instance.addPostFrameCallback((_) => _updateError());
          return error;
        },
        style: TextStyle(
          fontSize: 20.sp,
          color: AppColors.accent,
        ),
        decoration: InputDecoration(
          hintText: widget.hintText,
          hintStyle: TextStyle(
            color: AppColors.gray,
            fontSize: 16.sp,
          ),
          contentPadding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 12.h),
          prefixIcon: widget.svgIconPath != null
              ? Padding(
                  padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 12.h),
                  child: SvgPicture.asset(
                    widget.svgIconPath!,
                    height: 20.h,
                    width: 20.w,
                    colorFilter:  ColorFilter.mode(

                     _hasError?AppColors.error: AppColors.gray,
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
          disabledBorder: OutlineInputBorder(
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
      ),
    );
  }
}
