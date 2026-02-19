import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:Captain/core/common/widgets/custom_button.dart';
import 'package:Captain/core/common/widgets/responsive_widget.dart';
import 'package:Captain/core/constants/app_assets.dart';
import 'package:Captain/core/constants/app_string.dart';
import 'package:Captain/core/theme/app_theme.dart';

class CustomSelectImageDialog extends StatelessWidget {
  const CustomSelectImageDialog({super.key, required this.onTapCamera, required this.onTapGallery});

  final VoidCallback onTapCamera;
  final VoidCallback onTapGallery;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return ResponsiveBuilder(
      builder: (context, sizingInformation) {
        final bool isTablet = sizingInformation.deviceScreenType == DeviceScreenType.tablet;
        final bool isDesktop = sizingInformation.deviceScreenType == DeviceScreenType.desktop;
        double containerWidth = isDesktop
            ? 600.w
            : isTablet
            ? 500.w
            : double.infinity;
        double titleFontSize = isTablet
            ? 36.sp
            : isDesktop
            ? 40.sp
            : 32.sp;
        double descriptionFontSize = isTablet
            ? 22.sp
            : isDesktop
            ? 24.sp
            : 18.sp;
        double iconSize = isTablet
            ? 28.h
            : isDesktop
            ? 32.h
            : 24.h;
        double iconTextSize = isTablet
            ? 20.sp
            : isDesktop
            ? 24.sp
            : 16.sp;
        double iconContainerSize = isTablet
            ? 150.h
            : isDesktop
            ? 200.h
            : 100.h;

        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: Container(
            width: containerWidth,
            decoration: BoxDecoration(color: AppTheme.greyLightColor, borderRadius: BorderRadius.circular(20.r)),
            padding: EdgeInsets.all(isTablet ? 30.r : 20.r),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Title
                Text(
                  AppString.selectPhotoFrom,
                  style: textTheme.headlineSmall?.copyWith(color: AppTheme.whiteColor, fontWeight: FontWeight.w500, fontSize: titleFontSize),
                ),

                Gap(10.h),

                /// Description
                Text(
                  AppString.chooseAnImage,
                  style: textTheme.titleLarge?.copyWith(fontSize: descriptionFontSize, color: AppTheme.greyDarkColor),
                ),
                Gap(20.h),

                /// Image
                Row(
                  spacing: 20.w,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: onTapCamera,
                      child: Container(
                        height: iconContainerSize,
                        width: iconContainerSize,
                        alignment: AlignmentGeometry.center,
                        decoration: BoxDecoration(color: AppTheme.greyDarkColor, borderRadius: BorderRadius.circular(10.r)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          spacing: 10.h,
                          children: [
                            SvgPicture.asset(AppAssets.cameraIcon, height: iconSize, width: iconSize),
                            Text(
                              AppString.camera,
                              style: textTheme.bodyLarge?.copyWith(color: AppTheme.whiteColor, fontSize: iconTextSize),
                            ),
                          ],
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: onTapGallery,
                      child: Container(
                        height: iconContainerSize,
                        width: iconContainerSize,
                        alignment: AlignmentGeometry.center,
                        decoration: BoxDecoration(color: AppTheme.greyDarkColor, borderRadius: BorderRadius.circular(10.r)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          spacing: 10.h,
                          children: [
                            SvgPicture.asset(AppAssets.galleryIcon, height: iconSize, width: iconSize),
                            Text(
                              AppString.gallery,
                              style: textTheme.bodyLarge?.copyWith(color: AppTheme.whiteColor, fontSize: iconTextSize),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                Gap(30.h),

                /// Secondary Button (Optional)
                CustomButton(
                  onPressed: () {
                    context.pop();
                  },
                  text: AppString.back,
                  textColor: AppTheme.whiteColor,
                  variant: ButtonVariant.outlined,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
