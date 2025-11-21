

import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Responsive design utilities using screen_utils (sizer plugin)
/// Provides convenient methods for responsive sizing and breakpoints
class Responsive {
  /// Mobile breakpoint (< 600 width)
  static const double mobileBreakpoint = 600;

  /// Tablet breakpoint (600-900 width)
  static const double tabletBreakpoint = 900;

  /// Get responsive width - scales width based on screen size
  /// Example: Responsive.w(20) returns 20% of screen width
  static double w(double percentage) => percentage.w;

  /// Get responsive height - scales height based on screen size
  /// Example: Responsive.h(15) returns 15% of screen height
  static double h(double percentage) => percentage.h;

  /// Get responsive font size - scales text based on screen size
  /// Example: Responsive.sp(14) returns responsive font size
  static double sp(double fontSize) => fontSize.sp;

  /// Check if device is mobile (< 600 dp width)
  static bool get isMobile => 100.w < mobileBreakpoint;

  /// Check if device is tablet (600-900 dp width)
  static bool get isTablet =>
      100.w >= mobileBreakpoint && 100.w < tabletBreakpoint;

  /// Check if device is desktop (>= 900 dp width)
  static bool get isDesktop => 100.w >= tabletBreakpoint;

  /// Get device type
  static DeviceType get deviceType {
    if (isMobile) return DeviceType.mobile;
    if (isTablet) return DeviceType.tablet;
    return DeviceType.desktop;
  }
}

enum DeviceType { mobile, tablet, desktop }
