import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:Captain/core/common/widgets/responsive_widget.dart';
import 'package:Captain/core/theme/app_theme.dart';

class CustomIconWidget extends StatelessWidget {
  final Function() onTap;
  final String icon;
  final Color? backgroundColor, iconColor;
  final double? height, width, iconHeight, iconWidth;
  final EdgeInsets? padding, margin;

  const CustomIconWidget({
    super.key,
    required this.onTap,
    required this.icon,
    this.backgroundColor,
    this.iconColor,
    this.height,
    this.width,
    this.iconHeight,
    this.iconWidth,
    this.padding,
    this.margin,
  });

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      builder: (context, sizingInformation) {
        bool isLargeScreen = sizingInformation.isTablet || sizingInformation.isDesktop;
        return InkWell(
          onTap: onTap,
          highlightColor: Colors.transparent,
          splashColor: Colors.transparent,
          child: Container(
            height: height ?? (isLargeScreen ? 80.h : 50.h),
            width: height ?? (isLargeScreen ? 80.h : 50.h),
            alignment: Alignment.center,
            padding: padding ?? EdgeInsets.zero,
            margin: margin ?? EdgeInsets.zero,
            decoration: BoxDecoration(
              border: Border.all(color: AppTheme.whiteColor),
              color: backgroundColor ?? AppTheme.greyLightColor,
              shape: BoxShape.circle,
            ),
            child: SvgPicture.asset(
              icon,
              height: iconHeight ?? (isLargeScreen ? 34.h : 20.h),
              width: iconWidth ?? (isLargeScreen ? 34.h : 20.h),
              colorFilter: ColorFilter.mode(iconColor ?? AppTheme.whiteColor, BlendMode.srcIn),
            ),
          ),
        );
      },
    );
  }
}

class CustomRRectIconWidget extends StatelessWidget {
  final Function() onTap;
  final String? icon;
  final Color? backgroundColor, iconColor;
  final double? height, width, iconHeight, iconWidth, borderRadius;
  final EdgeInsets? padding, margin;
  final Widget? child;

  const CustomRRectIconWidget({
    super.key,
    required this.onTap,
    required this.icon,
    this.backgroundColor,
    this.iconColor,
    this.height,
    this.width,
    this.iconHeight,
    this.iconWidth,
    this.padding,
    this.borderRadius,
    this.margin,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      builder: (context, sizingInformation) {
        bool isLargeScreen = sizingInformation.isTablet || sizingInformation.isDesktop;
        return InkWell(
          onTap: onTap,
          highlightColor: Colors.transparent,
          splashColor: Colors.transparent,
          child: Container(
            height: height ?? (isLargeScreen ? 80.h : 60.h),
            width: height ?? (isLargeScreen ? 80.h : 60.h),
            alignment: Alignment.center,
            padding: padding ?? EdgeInsets.zero,
            margin: margin ?? EdgeInsets.zero,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(borderRadius ?? 10.r), color: backgroundColor ?? AppTheme.primaryColor),
            child: child ?? SvgPicture.asset(
              icon!,
              height: iconHeight ?? (isLargeScreen ? 34.h : 24.h),
              width: iconWidth ?? (isLargeScreen ? 34.h : 24.h),
              colorFilter: ColorFilter.mode(iconColor ?? AppTheme.textPrimaryColor, BlendMode.srcIn),
            ),
          ),
        );
      },
    );
  }
}
