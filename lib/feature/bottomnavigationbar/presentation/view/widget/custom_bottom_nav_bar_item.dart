import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:Captain/core/theme/app_theme.dart';

class CustomBottomNavBarItem extends StatelessWidget {
  final String icon;
  final bool isSelected;
  final bool isLargeScreen;

  const CustomBottomNavBarItem({super.key, required this.icon, required this.isSelected, required this.isLargeScreen});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: isLargeScreen ? 24.w : 14.w, vertical: isLargeScreen ? 24.h : 14.h),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isSelected ? AppTheme.greyDarkColor : Colors.transparent,
        border: Border.all(color: isSelected ? AppTheme.whiteColor : Colors.transparent),
      ),
      child: SvgPicture.asset(icon, height: isLargeScreen ? 48.h : 28.h, width: isLargeScreen ? 48.h : 28.h),
    );
  }
}
