import 'package:dio_practice/res/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class AppFont {
  AppFont._();

  static final String font = 'Montserrat';

  static TextStyle splash1 = TextStyle(
    fontSize: 22.sp,
    fontFamily: font,
    color: AppColors.primary,
    fontWeight: FontWeight.w600,
  );

  static TextStyle font16 = TextStyle(
    fontSize: 16.sp,
    fontFamily: font,
    color: AppColors.white,
    fontWeight: FontWeight.w600,
  );
  static TextStyle font24 = TextStyle(
    fontSize: 20.sp,
    fontFamily: font,
    color: AppColors.white,
    fontWeight: FontWeight.w600,
  );

  static TextStyle font12 = TextStyle(
    fontSize: 12.sp,
    fontFamily: font,
    color: AppColors.whiteGray,
    fontWeight: FontWeight.w600,
  );
  static TextStyle font14 = TextStyle(
    fontSize: 14.sp,
    fontFamily: font,
    color: AppColors.grey,
    fontWeight: FontWeight.w600,
  );
  static TextStyle font18 = TextStyle(
    fontSize: 18.sp,
    fontFamily: font,
    color: AppColors.white,
    fontWeight: FontWeight.w600,
  );
  static TextStyle storyLine = TextStyle(
    fontSize: 14,
    fontFamily: font,
    fontWeight: FontWeight.normal,
    color: AppColors.whiteGray,
    height: 1.6,
  );
}
