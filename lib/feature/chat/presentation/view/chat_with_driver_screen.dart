import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:Captain/core/common/widgets/responsive_widget.dart';
import 'package:Captain/core/theme/app_theme.dart';
import 'package:Captain/feature/chat/presentation/provider/chat_provider.dart';
import 'package:Captain/feature/chat/presentation/view/widget/chat_app_bar.dart';
import 'package:Captain/feature/chat/presentation/view/widget/chat_data_list.dart';
import 'package:Captain/feature/chat/presentation/view/widget/chat_send_message_image_emoji_widget.dart';
import 'package:provider/provider.dart';

class ChatWithDriverScreen extends StatefulWidget {
  const ChatWithDriverScreen({super.key});

  @override
  State<ChatWithDriverScreen> createState() => _ChatWithDriverScreenState();
}

class _ChatWithDriverScreenState extends State<ChatWithDriverScreen> {
  ChatProvider? providerR;
  ChatProvider? providerW;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      Provider.of<ChatProvider>(context, listen: false).getChat();
    });
  }

  ScrollController scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    providerW = context.watch<ChatProvider>();
    providerR = context.read<ChatProvider>();
    return GestureDetector(
      onTap: () {
        providerW!.isEmojiVisible = false;
      },
      child: ResponsiveBuilder(
        builder: (context, sizingInformation) {
          bool isLargeScreen = sizingInformation.isTablet || sizingInformation.isDesktop;

          return Scaffold(
            appBar: ChatAppBar(isLargeScreen: isLargeScreen),
            body: SingleChildScrollView(
              controller: scrollController,
              padding: EdgeInsets.symmetric(horizontal: isLargeScreen ? 30.w : 20.w),
              child: Column(
                children: [
                  Row(
                    spacing: 4.w,
                    children: [
                      Expanded(
                        child: Divider(thickness: 1.h, color: AppTheme.greyLightHoverColor.withValues(alpha: 0.2)),
                      ),
                      Text(
                        "Today",
                        style: Theme.of(context).textTheme.labelSmall!.copyWith(
                          color: AppTheme.greyLightHoverColor,
                          fontSize: isLargeScreen ? 14.sp : 8.sp,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                      Expanded(
                        child: Divider(thickness: 1.h, color: AppTheme.greyLightHoverColor.withValues(alpha: 0.2)),
                      ),
                    ],
                  ),
                  Gap(18.h),
                  ChatDataList(isLargeScreen: isLargeScreen),
                ],
              ),
            ),
            bottomNavigationBar: ChatSendMessageImageEmojiWidget(scrollController: scrollController, isLargeScreen: isLargeScreen),

          );
        },
      ),
    );
  }
}
