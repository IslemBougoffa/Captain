import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:Captain/core/common/widgets/responsive_widget.dart';
import 'package:Captain/core/constants/app_assets.dart';
import 'package:Captain/core/theme/app_theme.dart';

class ProfileTabWidget extends StatelessWidget {
  final String name;
  final VoidCallback? onTap;
  final bool? showDivider;
  final Color? textColor;
  final bool? showBackArrow;

  const ProfileTabWidget({super.key, required this.name, required this.onTap, this.showDivider, this.textColor, this.showBackArrow = true});

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      builder: (context, sizingInformation) {
        bool isLargeScreen = sizingInformation.isTablet || sizingInformation.isDesktop;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            children: [
              InkWell(
                onTap: onTap,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      name,
                      style: Theme.of(
                        context,
                      ).textTheme.titleLarge?.copyWith(fontSize: isLargeScreen ? 28.sp : 18.sp, color: textColor ?? AppTheme.whiteColor),
                    ),
                    showBackArrow == true
                        ? SvgPicture.asset(
                            AppAssets.arrowForwardIcon,
                            width: isLargeScreen ? 40.h : 30.h,
                            height: isLargeScreen ? 40.h : 30.h,
                            fit: BoxFit.cover,
                            colorFilter: ColorFilter.mode(textColor ?? AppTheme.whiteColor, BlendMode.srcIn),
                          )
                        : SizedBox.shrink(),
                  ],
                ),
              ),
              Gap(15.h),
              showDivider == true ? Divider(color: textColor ?? AppTheme.whiteColor) : SizedBox.shrink(),
              showDivider == true ? Gap(15.h) : SizedBox.shrink(),
            ],
          ),
        );
      },
    );
  }
}
