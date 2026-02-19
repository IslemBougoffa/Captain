import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:Captain/core/constants/app_assets.dart';
import 'package:Captain/core/theme/app_theme.dart';
import 'package:Captain/feature/home/data/model/notification_model.dart';

class NotificationCardWidget extends StatelessWidget {
  final NotificationModel notification;
  final int index;

  const NotificationCardWidget({
    super.key,
    required this.notification,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final String timeAgo = formatTimeAgo(notification.timestamp);
    final theme = Theme.of(context).textTheme;
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.r),
        color: index == 1 ? AppTheme.greyDarkColor : AppTheme.greyLightColor,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SvgPicture.asset(
            AppAssets.notificationIcon,
            height: 30.h,
            fit: BoxFit.cover,
          ),
          Gap(10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  notification.title,
                  style: theme.labelLarge?.copyWith(
                    fontSize: 18.sp,
                    color: AppTheme.whiteColor,
                  ),
                ),
                Gap(6.h),
                Text(
                  notification.description,
                  style: theme.bodyMedium?.copyWith(
                    color: AppTheme.greyLightHoverColor,
                  ),
                ),
              ],
            ),
          ),
          Text(
            timeAgo,
            style: theme.bodySmall?.copyWith(
              fontWeight: FontWeight.w300,
              color: AppTheme.greyLightHoverColor,
            ),
          ),
        ],
      ),
    );
  }

  String formatTimeAgo(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inSeconds < 60) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else {
      return '${timestamp.day}/${timestamp.month}';
    }
  }
}
