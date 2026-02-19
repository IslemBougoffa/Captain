import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:Captain/core/common/widgets/custom_icon_widget.dart';
import 'package:Captain/core/common/widgets/custom_select_image_dialog.dart';
import 'package:Captain/core/common/widgets/custom_text_form_field.dart';
import 'package:Captain/core/constants/app_assets.dart';
import 'package:Captain/core/constants/app_string.dart';
import 'package:Captain/core/theme/app_theme.dart';
import 'package:Captain/feature/chat/data/model/chat_with_other_data_model.dart';
import 'package:Captain/feature/chat/presentation/provider/chat_provider.dart';
import 'package:Captain/feature/chat/presentation/view/widget/chat_image_preview.dart';
import 'package:Captain/feature/chat/presentation/view/widget/emoji_widget.dart';
import 'package:provider/provider.dart';

class ChatSendMessageImageEmojiWidget extends StatefulWidget {
  final ScrollController scrollController;
  final bool isLargeScreen;

  const ChatSendMessageImageEmojiWidget({super.key, required this.scrollController, required this.isLargeScreen});

  @override
  State<ChatSendMessageImageEmojiWidget> createState() => _ChatSendMessageImageEmojiWidgetState();
}

class _ChatSendMessageImageEmojiWidgetState extends State<ChatSendMessageImageEmojiWidget> {
  ChatProvider? providerR;
  ChatProvider? providerW;
  final messageController = TextEditingController();
  final messageFocus = FocusNode();

  @override
  void initState() {
    super.initState();

    messageFocus.addListener(() {
      if (messageFocus.hasFocus && providerW != null && providerW!.isEmojiVisible) {
        providerW!.isEmojiVisible = false; // hide emoji when text field is focused
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    providerW = context.watch<ChatProvider>();
    providerR = context.read<ChatProvider>();
    return Container(
      padding: EdgeInsets.only(top: 20.h, bottom: providerW!.isEmojiVisible ? 0.h : MediaQuery.viewInsetsOf(context).bottom + 20.h),
      decoration: BoxDecoration(
        color: Colors.transparent,
        border: Border(
          top: BorderSide(color: AppTheme.chatDividerColor.withValues(alpha: widget.isLargeScreen ? 0.8 : 0.2)),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (providerW!.imageFile.isNotEmpty)
            ChatImagePreview(
              onRemove: () {
                providerR!.removeImage();
              },
              imagePath: providerW!.imageFile,
              isLargeScreen: widget.isLargeScreen,
            ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Row(
              spacing: widget.isLargeScreen ? 20.w : 10.w,
              children: [
                Expanded(
                  child: CustomTextFormField(
                    contentPadding: EdgeInsets.all(widget.isLargeScreen ? 26.r : 20.r),
                    prefixWidget: Padding(
                      padding: EdgeInsets.only(left: widget.isLargeScreen ? 26.w : 18.w, right: widget.isLargeScreen ? 20.w : 4.w),
                      child: GestureDetector(
                        onTap: () {
                          providerW!.isEmojiVisible = !providerW!.isEmojiVisible;
                          if (providerW!.isEmojiVisible) {
                            messageFocus.unfocus();
                          }
                        },
                        child: SvgPicture.asset(
                          AppAssets.emojiIcon,
                          width: widget.isLargeScreen ? 40.h : 24.h,
                          height: widget.isLargeScreen ? 40.h : 24.h,
                        ),
                      ),
                    ),

                    suffixIcon: GestureDetector(
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          builder: (context) {
                            return CustomSelectImageDialog(
                              onTapCamera: () {
                                providerR!.getImage(ImageSource.camera);
                                context.pop();
                              },
                              onTapGallery: () {
                                providerR!.getImage(ImageSource.gallery);
                                context.pop();
                              },
                            );
                          },
                        );
                      },
                      child: Padding(
                        padding: EdgeInsets.only(left: widget.isLargeScreen ? 10.w : 4.w, right: widget.isLargeScreen ? 26.w : 18.w),
                        child: SvgPicture.asset(
                          AppAssets.pinIcon,
                          width: widget.isLargeScreen ? 40.h : 24.h,
                          height: widget.isLargeScreen ? 40.h : 24.h,
                        ),
                      ),
                    ),
                    textInputAction: TextInputAction.newline,
                    filled: true,
                    hintText: AppString.sendAMessage,
                    controller: messageController,
                    focusNode: messageFocus,
                    onTapOutside: (p0) {
                      messageFocus.unfocus();
                    },
                  ),
                ),
                CustomRRectIconWidget(
                  onTap: () {
                    ChatWithDriverDataModel model = ChatWithDriverDataModel(
                      dateTime: DateTime.now(),
                      chat: messageController.text,
                      isSender: false,
                      image: providerW!.imageFile,
                      isSeen: true,
                    );
                    log("message image data ${model.image}");

                    if (messageController.text.isNotEmpty || providerW!.imageFile.isNotEmpty) {
                      providerR!.sendMessage(model: model);
                      WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
                        widget.scrollController.animateTo(
                          widget.scrollController.position.maxScrollExtent,
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeOut,
                        );
                      });
                      messageController.clear();
                    }
                  },
                  icon: AppAssets.sendMessageIcon,
                ),
              ],
            ),
          ),
          if (providerW!.isEmojiVisible) Gap(20.h),
          if (providerW!.isEmojiVisible)
            EmojiWidget(
              isLargeScreen: widget.isLargeScreen,
              onEmojiSelected: (category, emoji) {
                messageController.text = messageController.text + emoji.emoji;
              },
              onBackspacePressed: () {
                providerW!.isEmojiVisible = false;
              },
              scrollController: widget.scrollController,
            ),
        ],
      ),
    );
  }
}
