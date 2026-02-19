import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:Captain/core/common/widgets/custom_button.dart';
import 'package:Captain/core/common/widgets/custom_styled_rich_text.dart';
import 'package:Captain/core/common/widgets/responsive_widget.dart';
import 'package:Captain/core/theme/app_theme.dart';

class CustomDialogueWidget extends StatelessWidget {
  final String title;
  final String description;
  final String imageAsset;
  final String primaryButtonText;
  final VoidCallback onPrimaryPressed;
  final String secondaryButtonText;
  final VoidCallback? onSecondaryPressed;
  final Color? buttonBackgroundColor;
  final Color? textColor;
  final bool? showButton;
  final ButtonVariant? buttonVariant;

  const CustomDialogueWidget({
    super.key,
    required this.title,
    required this.description,
    required this.imageAsset,
    required this.primaryButtonText,
    required this.onPrimaryPressed,
    required this.secondaryButtonText,
    this.onSecondaryPressed,
    this.buttonBackgroundColor,
    this.textColor,
    this.showButton = true, this.buttonVariant,
  });

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      builder: (context, sizingInformation) {
        final bool isTablet = sizingInformation.deviceScreenType == DeviceScreenType.tablet;
        final bool isDesktop = sizingInformation.deviceScreenType == DeviceScreenType.desktop;
        double containerWidth = isDesktop
            ? 600.w
            : isTablet
            ? 500.w
            : double.infinity;
        double descriptionFontSize = isTablet
            ? 22.sp
            : isDesktop
            ? 24.sp
            : 18.sp;
        double imageHeight = isTablet
            ? 200.h
            : isDesktop
            ? 220.h
            : 140.h;
        double horizontalPadding = isTablet
            ? 80.w
            : isDesktop
            ? 150.w
            : 20.w;
        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: Dialog(
            backgroundColor: Colors.transparent,
            insetPadding: EdgeInsets.zero,
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: EdgeInsets.only(left: horizontalPadding, right: horizontalPadding, bottom: 20.h),
                child: Container(
                  width: containerWidth,
                  decoration: BoxDecoration(color: AppTheme.greyLightColor, borderRadius: BorderRadius.circular(20.r)),
                  padding: EdgeInsets.all(isTablet ? 30.r : 20.r),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomStyledRichText(
                        text: title,
                        highlightedWords: ["LogOut", "Delete"],
                        textAlign: TextAlign.start,
                        isTablet: isTablet,
                        defaultColor: AppTheme.redColor,
                      ),
                      Gap(10.h),
                      Text(
                        description,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: descriptionFontSize, color: AppTheme.greyDarkColor),
                      ),
                      Gap(20.h),
                      Container(
                        height: imageHeight,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12.r),
                          image: DecorationImage(image: AssetImage(imageAsset), fit: BoxFit.cover),
                        ),
                      ),
                      Gap(20.h),
                      CustomButton(
                        variant: buttonVariant ?? ButtonVariant.filled,
                        onPressed: onPrimaryPressed,
                        text: primaryButtonText,
                        textColor: textColor ?? AppTheme.whiteColor,
                        backgroundColor: buttonBackgroundColor ?? AppTheme.redColor,
                      ),
                      Gap(10.h),
                      if (showButton == true)
                        CustomButton(

                          onPressed:
                              onSecondaryPressed ??
                              () {
                                context.pop();
                              },
                          text: secondaryButtonText,
                          textColor: AppTheme.whiteColor,
                          backgroundColor: AppTheme.greyDarkColor,
                          borderSide: BorderSide(color: AppTheme.whiteColor),
                          variant: ButtonVariant.outlined,
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
