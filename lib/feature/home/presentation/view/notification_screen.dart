import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:Captain/core/common/widgets/custom_appbar.dart';
import 'package:Captain/core/constants/app_string.dart';
import 'package:Captain/feature/home/presentation/provider/home_provider.dart';
import 'package:Captain/feature/home/presentation/view/widget/notification_card_widget.dart';
import 'package:provider/provider.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HomeProvider>(context, listen: false);
    return Scaffold(
      appBar: CustomAppBar(title: AppString.notification),
      body: ListView.separated(
        padding: EdgeInsets.all(20.r),
        separatorBuilder: (context, index) => Gap(20.h),
        itemCount: provider.mockNotifications.length,
        itemBuilder: (context, index) {
          return NotificationCardWidget(notification: provider.mockNotifications[index], index: index);
        },
      ),
    );
  }
}
