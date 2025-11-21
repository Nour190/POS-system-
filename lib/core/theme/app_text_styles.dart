import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'app_colors.dart';

/// Comprehensive text styles management following Inter font family
/// Based on design system with Display, Heading, Body, Button, and Caption styles
class AppTextStyles {
  static const String fontFamily = 'Inter';

  // ============ DISPLAY STYLES ============
  /// Display/Title styles - largest text hierarchy
  static TextStyle displayTitleMedium = TextStyle(
    fontSize: 32.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: AppColors.neutral900,
    height: 40 / 32,
    letterSpacing: -0.20 / 32,
  );

  static TextStyle displayTitleBold = TextStyle(
    fontSize: 32.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: AppColors.neutral900,
    height: 40 / 32,
    letterSpacing: -0.20 / 32,
  );

  static TextStyle displayTitleSemiBold = TextStyle(
    fontSize: 32.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: AppColors.neutral900,
    height: 40 / 32,
    letterSpacing: -0.20 / 32,
  );

  // ============ HEADING STYLES ============
  /// H1 - Heading 1 (28px)
  static TextStyle headingH1Medium = TextStyle(
    fontSize: 28.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: AppColors.neutral900,
    height: 36 / 28,
    letterSpacing: -0.20 / 28,
  );

  static TextStyle headingH1Bold = TextStyle(
    fontSize: 28.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: AppColors.neutral900,
    height: 36 / 28,
    letterSpacing: -0.20 / 28,
  );

  static TextStyle headingH1SemiBold = TextStyle(
    fontSize: 28.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: AppColors.neutral900,
    height: 36 / 28,
    letterSpacing: -0.20 / 28,
  );

  /// H2 - Heading 2 (24px)
  static TextStyle headingH2Medium = TextStyle(
    fontSize: 24.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: AppColors.neutral900,
    height: 30 / 24,
    letterSpacing: -0.15 / 24,
  );

  static TextStyle headingH2Bold = TextStyle(
    fontSize: 24.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: AppColors.neutral900,
    height: 30 / 24,
    letterSpacing: -0.15 / 24,
  );

  static TextStyle headingH2SemiBold = TextStyle(
    fontSize: 24.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: AppColors.neutral900,
    height: 30 / 24,
    letterSpacing: -0.15 / 24,
  );

  /// H3 - Heading 3 (20px)
  static TextStyle headingH3Medium = TextStyle(
    fontSize: 20.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: AppColors.neutral900,
    height: 24 / 20,
  );

  static TextStyle headingH3Bold = TextStyle(
    fontSize: 20.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: AppColors.neutral900,
    height: 24 / 20,
  );

  static TextStyle headingH3SemiBold = TextStyle(
    fontSize: 20.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: AppColors.neutral900,
    height: 24 / 20,
  );

  // ============ BODY STYLES ============
  /// Body - Regular (16px)
  static TextStyle bodyRegularRegular = TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    color: AppColors.neutral900,
    height: 24 / 16,
  );

  static TextStyle bodyRegularMedium = TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: AppColors.neutral900,
    height: 24 / 16,
  );

  static TextStyle bodyRegularSemiBold = TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: AppColors.neutral900,
    height: 24 / 16,
  );

  static TextStyle bodyRegularBold = TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: AppColors.neutral900,
    height: 24 / 16,
  );

  /// Body - Small (14px)
  static TextStyle bodySmallRegular = TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    color: AppColors.neutral900,
    height: 20 / 14,
  );

  static TextStyle bodySmallMedium = TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: AppColors.neutral900,
    height: 20 / 14,
  );

  static TextStyle bodySmallSemiBold = TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: AppColors.neutral900,
    height: 20 / 14,
  );

  static TextStyle bodySmallBold = TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
    color: AppColors.neutral900,
    height: 20 / 14,
  );

  // ============ BUTTON TEXT STYLES ============
  static TextStyle buttonTextMedium = TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: Colors.white,
    height: 16 / 14,
  );

  static TextStyle buttonTextSemiBold = TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: Colors.white,
    height: 16 / 14,
  );

  // ============ CAPTION/LABEL STYLES ============
  /// Caption - Label styles (12px)
  static TextStyle captionLabelRegular = TextStyle(
    fontSize: 12.sp,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
    color: AppColors.neutral700,
    height: 16 / 12,
  );

  static TextStyle captionLabelMedium = TextStyle(
    fontSize: 12.sp,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
    color: AppColors.neutral700,
    height: 16 / 12,
  );

  static TextStyle captionLabelSemiBold = TextStyle(
    fontSize: 12.sp,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
    color: AppColors.neutral700,
    height: 16 / 12,
  );

  // // // ============ LEGACY ALIASES (for backward compatibility) ============
  // static TextStyle headingXL = headingH1Bold;
  // static TextStyle headingL = headingH2Bold;
  // static TextStyle headingM = headingH3Bold;
  // static TextStyle bodyL = bodyRegularMedium;
  // static TextStyle bodyM = bodySmallMedium;
  // static TextStyle labelL = captionLabelSemiBold;
  // static TextStyle labelM = captionLabelMedium;
  // static TextStyle captionL = captionLabelRegular;
  // static TextStyle buttonM = buttonTextSemiBold;
}
