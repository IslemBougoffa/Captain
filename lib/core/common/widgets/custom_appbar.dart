import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:Captain/core/common/widgets/custom_icon_widget.dart';
import 'package:Captain/core/common/widgets/responsive_widget.dart';
import 'package:Captain/core/constants/app_assets.dart';
import 'package:Captain/core/routes/routes_name.dart';
import 'package:Captain/core/theme/app_theme.dart';
import 'package:Captain/feature/bottomnavigationbar/presentation/provider/bottombar_provider.dart';
import 'package:provider/provider.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final VoidCallback? onLeadingTap;
  final VoidCallback? onTrailingTap;
  final bool isTrailing, isLeading;
  final String? trailingIcon;

  const CustomAppBar({
    super.key,
    this.title,
    this.onLeadingTap,
    this.onTrailingTap,
    this.isTrailing = false,
    this.trailingIcon,
    this.isLeading = true,
  });

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      builder: (context, sizingInformation) {
        bool isLargeScreen = sizingInformation.isTablet || sizingInformation.isDesktop;

        return AppBar(
          backgroundColor: AppTheme.backgroundColor,
          forceMaterialTransparency: true,
          automaticallyImplyLeading: false,
          elevation: 0,
          titleSpacing: 0,
          clipBehavior: Clip.none,
          animateColor: false,
          shadowColor: AppTheme.backgroundColor,
          bottomOpacity: 0,
          surfaceTintColor: Colors.transparent,
          foregroundColor: AppTheme.backgroundColor,
          leading: isLeading
              ? CustomIconWidget(
                  onTap: onLeadingTap ?? () => context.pop(),
                  icon: AppAssets.backArrowIcon,
                  margin: EdgeInsets.fromLTRB(20.w, 0, 0.w, 0),
                )
              : null,
          leadingWidth: isLargeScreen ? 100.w : 70.w,
          title: title != null
              ? Text(
                  title!,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w500, color: AppTheme.whiteColor),
                )
              : null,
          actions: [
            if (isTrailing)
              CustomIconWidget(
                margin: EdgeInsets.only(right: 20.w),
                onTap: onTrailingTap ?? () {},
                icon: trailingIcon ?? AppAssets.shareIcon,
              ),
          ],
        );
      },
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(80.h);
}

class CustomBottomAppBar extends StatelessWidget implements PreferredSizeWidget {

  const CustomBottomAppBar({super.key,});

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      builder: (context, sizingInformation) {
        bool isLargeScreen = sizingInformation.isTablet || sizingInformation.isDesktop;
        return Consumer<BottomBarProvider>(
          builder: (context, value, child) {
            return AppBar(
              surfaceTintColor: Colors.transparent,
              backgroundColor: AppTheme.backgroundColor,
              forceMaterialTransparency: true,
              automaticallyImplyLeading: false,
              elevation: 0,
              titleSpacing: 0,
              clipBehavior: Clip.none,
              animateColor: false,
              shadowColor: AppTheme.backgroundColor,
              bottomOpacity: 0,
              foregroundColor: AppTheme.backgroundColor,
              leading: GestureDetector(
                onTap: () {
                  value.onItemTapped(3);
                  StatefulNavigationShell.of(context).goBranch(3);
                },
                child: Container(
                  height: isLargeScreen ? 100.h : 50.h,
                  width: isLargeScreen ? 100.h : 50.h,
                  alignment: AlignmentGeometry.center,
                  margin: EdgeInsets.fromLTRB(20.w, 0.h, 10.w, 0),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppTheme.whiteColor),
                    boxShadow: [BoxShadow(color: AppTheme.backgroundColor, offset: Offset(1.5, 1.5))],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: ClipOval(
                    child: CachedNetworkImage(
                      imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTFvDoY9f33tMM-TI3-8615aaivmuBWat6qMg&s',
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
              ),
              actions: [

                CustomIconWidget(
                  margin: EdgeInsets.only(right: 20.w),
                  onTap: () {
                    context.pushNamed(Routes.notificationScreen.name);
                  },
                  icon: AppAssets.notificationIcon,
                ),
              ],
              leadingWidth: isLargeScreen ? 120.w : 80.w,
            );
          },
        );
      },
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(80.h);
}
