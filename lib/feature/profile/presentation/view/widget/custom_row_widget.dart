import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:Captain/core/common/widgets/responsive_widget.dart';
import 'package:Captain/core/theme/app_theme.dart';

class CustomRowWidget extends StatelessWidget {
  final String question;
  final String answer;
  final bool? showDivider;
  final Color? dividerColor;

  const CustomRowWidget({super.key, required this.question, required this.answer, required this.dividerColor, this.showDivider});

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      builder: (context, sizingInformation) {
        bool isLargeScreen = sizingInformation.isTablet || sizingInformation.isDesktop;
        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  question,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyLarge?.copyWith(fontSize: isLargeScreen ? 25.sp : 16.sp, color: AppTheme.greyLightHoverColor),
                ),
                Text(
                  answer,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: isLargeScreen ? 27.sp : 18.sp, color: AppTheme.whiteColor),
                ),
              ],
            ),
            Gap(isLargeScreen ? 20.h : 10.h),
            showDivider == true ? Divider(color: dividerColor ?? AppTheme.whiteColor) : SizedBox.shrink(),
            showDivider == true ? Gap(15.h) : SizedBox.shrink(),
          ],
        );
      },
    );
  }
}
