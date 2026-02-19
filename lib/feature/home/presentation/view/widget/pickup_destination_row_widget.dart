import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:Captain/core/common/widgets/dashed_vertical_line.dart';
import 'package:Captain/core/constants/app_assets.dart';
import 'package:Captain/core/constants/app_string.dart';
import 'package:Captain/core/theme/app_theme.dart';

class PickupDestinationRowWidget extends StatelessWidget {
  final String pickupText;
  final String destinationText;

  const PickupDestinationRowWidget({
    super.key,
    required this.pickupText,
    required this.destinationText,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return Row(
      children: [
        Column(
          children: [
            Container(
              width: 20.h,
              height: 20.h,
              decoration: const BoxDecoration(
                color: AppTheme.greenColor,
                shape: BoxShape.circle,
              ),
            ),
            Gap(5.h),
            DashedVerticalLine(
              color: AppTheme.offWhiteColor,
              dashHeight: 4.h,
              gapHeight: 4.h,
              height: 35.h,
            ),
            Gap(5.h),
            SvgPicture.asset(AppAssets.locationIcon, height: 20.h, width: 20.h),
          ],
        ),
        Gap(20.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: MediaQuery.sizeOf(context).width,
                padding: EdgeInsets.all(15.r),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.r),
                  color: AppTheme.greyDarkColor,
                ),
                child: Text(
                  pickupText,
                  style: theme.bodyMedium?.copyWith(color: AppTheme.whiteColor),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Gap(10.h),
              Container(
                width: MediaQuery.sizeOf(context).width,
                padding: EdgeInsets.all(15.r),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.r),
                  color: AppTheme.greyDarkColor,
                ),
                child: Text(
                  destinationText,
                  style: theme.bodyMedium?.copyWith(color: AppTheme.whiteColor),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class RideLocationDetailsWidget extends StatelessWidget {
  final String pickupLocation;
  final String destinationLocation;
  final bool isLargeScreen;

  const RideLocationDetailsWidget({
    super.key,
    required this.pickupLocation,
    required this.destinationLocation,
    required this.isLargeScreen,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 24.h,
              height: 24.h,
              decoration: const BoxDecoration(
                color: AppTheme.greenColor,
                shape: BoxShape.circle,
              ),
            ),
            Gap(5.h),
            DashedVerticalLine(
              color: AppTheme.offWhiteColor,
              dashHeight: 4.h,
              gapHeight: 4.h,
              height: isLargeScreen ? 80.h :95.h,
            ),
            Gap(5.h),
            SvgPicture.asset(AppAssets.locationIcon, height: 24.h, width: 24.h),
          ],
        ),
        Gap(20.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppString.pickUp,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppTheme.whiteColor),
              ),
              Gap(6.h),
              Text(
                pickupLocation,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppTheme.greyLightHoverColor),
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
              ),
              Gap(18.h),
              Divider(color: AppTheme.greyDarkColor),
              Gap(18.h),
              Text(
                AppString.destination,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppTheme.whiteColor),
              ),
              Gap(6.h),
              Text(
                destinationLocation,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppTheme.greyLightHoverColor),
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
