import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart' show SvgPicture;
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:Captain/core/constants/app_assets.dart';
import 'package:Captain/core/theme/app_theme.dart';
import 'package:Captain/feature/chat/presentation/provider/chat_provider.dart';
import 'package:provider/provider.dart';

class ChatDataList extends StatefulWidget {
  final bool isLargeScreen;

  const ChatDataList({super.key, required this.isLargeScreen});

  @override
  State<ChatDataList> createState() => _ChatDataListState();
}

class _ChatDataListState extends State<ChatDataList> {
  @override
  Widget build(BuildContext context) {
    final providerW = context.watch<ChatProvider>();
    return ListView.separated(
      separatorBuilder: (context, index) => Gap(20.h),
      itemCount: providerW.sendMessageList.length,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      padding: EdgeInsets.only(bottom: 20.h),
      itemBuilder: (context, index) {
        final messageData = providerW.sendMessageList[index];
        final isDriver = messageData.isSender;
        return Align(
          alignment: isDriver ? Alignment.centerLeft : FractionalOffset.centerRight,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: isDriver ? CrossAxisAlignment.start : CrossAxisAlignment.end,
            spacing: 5.h,
            children: [
              Container(
                constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.6),
                padding: EdgeInsets.all(12.r),
                decoration: BoxDecoration(
                  color: AppTheme.greyLightColor,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(10.r),
                    topLeft: Radius.circular(10.r),
                    bottomLeft: Radius.circular(isDriver ? 0 : 10.r),
                    bottomRight: Radius.circular(isDriver ? 10.r : 0),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (messageData.image != null && messageData.image!.isNotEmpty)
                      Column(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(6.r),
                            child: Image.file(
                              File(messageData.image!),
                              height: widget.isLargeScreen ? 350.h : null,
                              width: widget.isLargeScreen ? 300.h : null,
                              fit: BoxFit.fill,
                            ),
                          ),
                          Gap(10.h),
                        ],
                      ),
                    if (messageData.chat.isNotEmpty)
                      Text(
                        messageData.chat,
                        style: Theme.of(
                          context,
                        ).textTheme.bodyMedium!.copyWith(color: AppTheme.whiteColor, fontSize: widget.isLargeScreen ? 20.sp : 14.sp),
                      ),
                  ],
                ),
              ),

              Row(
                mainAxisAlignment: messageData.isSender ? MainAxisAlignment.start : MainAxisAlignment.end,
                spacing: 4.w,
                children: [
                  Text(
                    DateFormat("hh : mm a").format(messageData.dateTime),
                    style: Theme.of(context).textTheme.labelSmall!.copyWith(
                      fontWeight: FontWeight.w300,
                      fontSize: widget.isLargeScreen ? 14.sp : 8.sp,
                      color: AppTheme.greyLightHoverColor,
                    ),
                  ),
                  if (!isDriver)
                    SvgPicture.asset(
                      messageData.isSeen ? AppAssets.seenMessageIcon : AppAssets.unseenMessageIcon,
                      height: widget.isLargeScreen ? 14.h : 10.h,
                      width: widget.isLargeScreen ? 14.h : 10.h,
                      fit: BoxFit.scaleDown,
                    ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
