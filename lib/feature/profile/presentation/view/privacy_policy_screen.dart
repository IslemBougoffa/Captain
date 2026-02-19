import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:Captain/core/common/widgets/custom_appbar.dart';
import 'package:Captain/core/common/widgets/responsive_widget.dart';
import 'package:Captain/core/constants/app_string.dart';
import 'package:Captain/core/theme/app_theme.dart';

class PrivacyPolicyScreen extends StatefulWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  State<PrivacyPolicyScreen> createState() => _PrivacyPolicyScreenState();
}

class _PrivacyPolicyScreenState extends State<PrivacyPolicyScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: AppString.privacyPolicy),
      body: ResponsiveBuilder(
        builder: (context, sizingInformation) {
          bool isLargeScreen = sizingInformation.isTablet || sizingInformation.isDesktop;
          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: isLargeScreen ? 40.h : 20.h),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: AppTheme.greyLightColor),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Introduction",
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(color: AppTheme.whiteColor, fontSize: isLargeScreen ? 34.sp : 24.sp),
                  ),
                  Gap(10),
                  Text(
                    "At Captain,Accessible From Captain.Com, One Of Our Main Priorities Is The Privacy Of Our Visitors. This Privacy Policy Document Contains Types Of Information That Is Collected And Recorded By Captain And How We Use It.",
                    style: Theme.of(
                      context,
                    ).textTheme.bodyLarge?.copyWith(fontSize: isLargeScreen ? 26.sp : 16.sp, color: AppTheme.greyLightHoverColor),
                  ),
                  Gap(20.h),
                  Divider(color: AppTheme.greyDarkColor),
                  Gap(20),
                  Text(
                    "What We Collect",
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(color: AppTheme.whiteColor, fontSize: isLargeScreen ? 34.sp : 24.sp),
                  ),
                  Gap(10),
                  Text(
                    "If You Have Additional Questions or Require More Information About Our Privacy Policy, Do Not Hesitate To Contact Us.",
                    style: Theme.of(
                      context,
                    ).textTheme.bodyLarge?.copyWith(fontSize: isLargeScreen ? 26.sp : 16.sp, color: AppTheme.greyLightHoverColor),
                  ),
                  Gap(20.h),
                  Divider(color: AppTheme.greyDarkColor),
                  Gap(20),
                  Text(
                    "How We Use It",
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(color: AppTheme.whiteColor, fontSize: isLargeScreen ? 34.sp : 24.sp),
                  ),
                  Gap(10),
                  Text(
                    "This Privacy Policy Applies Only To Our Online Activities And Is Valid For Visitors To Our Website With Regards To The Information That They Shared And/Or Collect In Captain. This Policy Is Not Applicable To Any Information Collected Offline Or Via Channels Other Than This Website. Our Privacy Policy Was Created With The Help Of The Free Privacy Policy Generator.",
                    style: Theme.of(
                      context,
                    ).textTheme.bodyLarge?.copyWith(fontSize: isLargeScreen ? 26.sp : 16.sp, color: AppTheme.greyLightHoverColor),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
