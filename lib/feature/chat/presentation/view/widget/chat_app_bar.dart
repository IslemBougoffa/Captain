import 'package:Captain/core/constants/app_imports.dart';

class ChatAppBar extends StatelessWidget implements PreferredSizeWidget {
  final bool isLargeScreen;

  const ChatAppBar({super.key, this.isLargeScreen = false});

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      builder: (context, sizingInformation) {
        final bool isTablet = sizingInformation.isTablet;
        final bool isDesktop = sizingInformation.isDesktop;

        final double avatarSize = isDesktop
            ? 56.h
            : isTablet
            ? 52.h
            : 44.h;
        final double leadingWidthValue = isDesktop
            ? 50.w
            : isTablet
            ? 40.w
            : 30.w;
        final double backIconSize = isDesktop
            ? 36.h
            : isTablet
            ? 22.h
            : 20.h;
        final double titleFontSize = isDesktop
            ? 20.sp
            : isTablet
            ? 18.sp
            : 16.sp;
        final double subtitleFontSize = isDesktop
            ? 14.sp
            : isTablet
            ? 13.sp
            : 12.sp;

        final double toolbarHeight = isDesktop
            ? 72.h
            : isTablet
            ? 64.h
            : 56.h;

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: isLargeScreen ? 30.w : 20.w),
          child: AppBar(
            forceMaterialTransparency: true,
            toolbarHeight: toolbarHeight,
            leadingWidth: leadingWidthValue,
            leading: GestureDetector(
              onTap: () => context.pop(),

              child: SvgPicture.asset(AppAssets.backArrowIcon, height: backIconSize, width: backIconSize, fit: BoxFit.contain),
            ),
            title: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: avatarSize,
                  width: avatarSize,
                  child: ClipOval(
                    child: CachedNetworkImage(
                      imageUrl:
                          "https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8dXNlciUyMHByb2ZpbGV8ZW58MHx8MHx8fDA%3D&fm=jpg&q=60&w=3000",
                      fit: BoxFit.cover,
                      errorWidget: (context, url, error) {
                        return Image.asset(AppAssets.dummyImage);
                      },
                      placeholder: (context, url) {
                        return Image.asset(AppAssets.dummyImage);
                      },
                    ),
                  ),
                ),
                Gap(10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Prabhat Hayre",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(
                          context,
                        ).textTheme.bodyLarge!.copyWith(fontSize: titleFontSize, color: AppTheme.whiteColor, fontWeight: FontWeight.w500),
                      ),
                      Text(
                        "+91 98765 43210",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(
                          context,
                        ).textTheme.bodySmall!.copyWith(fontSize: subtitleFontSize, fontWeight: FontWeight.w300, color: AppTheme.greyLightHoverColor),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Size get preferredSize {
    final double screenWidth = ScreenUtil().screenWidth;
    final bool isTablet = screenWidth >= 600 && screenWidth < 1024;
    final bool isDesktop = screenWidth >= 1024;
    final double height = isDesktop
        ? 72.h
        : isTablet
        ? 64.h
        : 56.h;
    return Size.fromHeight(height);
  }
}
