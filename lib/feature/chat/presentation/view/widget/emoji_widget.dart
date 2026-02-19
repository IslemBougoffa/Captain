import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:Captain/core/theme/app_theme.dart';

class EmojiWidget extends StatelessWidget {
  const EmojiWidget({
    super.key,
    required this.onEmojiSelected,
    required this.onBackspacePressed,
    required this.scrollController,
    required this.isLargeScreen,
  });

  final void Function(Category?, Emoji) onEmojiSelected;
  final void Function() onBackspacePressed;
  final ScrollController scrollController;
  final bool isLargeScreen;

  @override
  Widget build(BuildContext context) {
    return EmojiPicker(
      onEmojiSelected: onEmojiSelected,
      onBackspacePressed: () {},
      scrollController: scrollController,
      config: Config(
        height: isLargeScreen ? 512.h : 350.h,
        bottomActionBarConfig: BottomActionBarConfig(backgroundColor: AppTheme.greyLightColor, enabled: false),
        categoryViewConfig: CategoryViewConfig(
          backgroundColor: AppTheme.greyLightColor,
          dividerColor: AppTheme.chatDividerColor,
          iconColorSelected: AppTheme.primaryColor,
          indicatorColor: AppTheme.primaryColor,
          tabBarHeight: isLargeScreen ? 80.h : 46.h,
        ),
        emojiViewConfig: EmojiViewConfig(
          columns: isLargeScreen ? 10 : 7,
          backgroundColor: AppTheme.greyLightColor,
          emojiSizeMax: isLargeScreen ? 56.h : 28.h,
        ),
      ),
    );
  }
}
