import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:Captain/core/constants/app_assets.dart';

class ChatImagePreview extends StatelessWidget {
  final bool isLargeScreen;

  const ChatImagePreview({super.key, required this.onRemove, required this.imagePath, required this.isLargeScreen});

  final String imagePath;
  final void Function() onRemove;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(left: 20.w, bottom: 20.h),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.r)),
      height: isLargeScreen ? 200.h : 70.h,
      width: isLargeScreen ? 200.h : 70.h,
      child: Stack(
        alignment: AlignmentGeometry.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(10.r),
            child: Image.file(File(imagePath), height: isLargeScreen ? 160.h : 60.h, width: isLargeScreen ? 160.h : 60.h, fit: BoxFit.fill),
          ),
          Align(
            alignment: AlignmentGeometry.topRight,
            child: GestureDetector(
              onTap: onRemove,
              child: SvgPicture.asset(AppAssets.closeIcon, height: isLargeScreen ? 40.h : 20.h, width: isLargeScreen ? 40.h : 20.h),
            ),
          ),
        ],
      ),
    );
  }
}
