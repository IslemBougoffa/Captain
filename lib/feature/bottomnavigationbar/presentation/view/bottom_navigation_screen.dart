import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:Captain/core/common/widgets/responsive_widget.dart';
import 'package:Captain/core/constants/app_assets.dart';
import 'package:Captain/core/theme/app_theme.dart';
import 'package:Captain/feature/bottomnavigationbar/presentation/provider/bottombar_provider.dart';
import 'package:Captain/feature/bottomnavigationbar/presentation/view/widget/custom_bottom_nav_bar_item.dart' show CustomBottomNavBarItem;
import 'package:provider/provider.dart';

class BottomNavigationScreen extends StatefulWidget {
  final StatefulNavigationShell navigationShell;

  const BottomNavigationScreen({super.key, required this.navigationShell});

  @override
  State<BottomNavigationScreen> createState() => _BottomNavigationScreenState();
}

class _BottomNavigationScreenState extends State<BottomNavigationScreen> {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  BottomBarProvider providerR = BottomBarProvider();
  BottomBarProvider providerW = BottomBarProvider();

  void _onItemTapped(int index) {
    if (providerR.selectedIndex != index) {
      providerR.onItemTapped(index);
      widget.navigationShell.goBranch(index, initialLocation: index == widget.navigationShell.currentIndex);
    }
  }

  @override
  Widget build(BuildContext context) {
    providerR = context.read<BottomBarProvider>();
    providerW = context.watch<BottomBarProvider>();
    return ResponsiveBuilder(
      builder: (context, sizingInformation) {
        final isLargeScreen = sizingInformation.isTablet || sizingInformation.isDesktop;
        return PopScope(
          canPop: providerW.selectedIndex == 0,
          onPopInvokedWithResult: (didPop, result) {
            if (providerW.selectedIndex > 0) {
              _onItemTapped(0);
            }
          },
          child: Scaffold(
            key: scaffoldKey,
            body: widget.navigationShell,
            backgroundColor: Colors.white,
            extendBody: true,
            resizeToAvoidBottomInset: false,
            bottomNavigationBar: Container(
              margin: EdgeInsets.fromLTRB(
              MediaQuery.of(context).size.width * (isLargeScreen ? 0.06 : 0.05),
              MediaQuery.of(context).size.height * 0.012,
              MediaQuery.of(context).size.width * (isLargeScreen ? 0.06 : 0.05),
              MediaQuery.of(context).size.height * (isLargeScreen ? 0.025 : 0.015),
            ),
              padding: EdgeInsets.all(isLargeScreen ? 20.r : 10.r),
              decoration: BoxDecoration(color: AppTheme.greyLightColor, borderRadius: BorderRadius.circular(isLargeScreen ? 80.r : 40.r)),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildNavItem(AppAssets.homeIcon, 0, isLargeScreen),
                  _buildNavItem(AppAssets.carFillIcon, 1, isLargeScreen),
                  _buildNavItem(AppAssets.promosFillIcon, 2, isLargeScreen),
                  _buildNavItem(AppAssets.profileFillIcon, 3, isLargeScreen),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildNavItem(String iconPath, int index, bool isLargeScreen) {
    String displayIcon;
    switch (iconPath) {
      case AppAssets.homeIcon:
        displayIcon = index == providerW.selectedIndex ? AppAssets.homeFillIcon : AppAssets.homeIcon;
        break;
      case AppAssets.promosFillIcon:
        displayIcon = index == providerW.selectedIndex ? AppAssets.promosFillIcon : AppAssets.promosUnFillIcon;
        break;
      case AppAssets.carFillIcon:
        displayIcon = index == providerW.selectedIndex ? AppAssets.carFillIcon : AppAssets.carIcon;
        break;
      case AppAssets.profileFillIcon:
        displayIcon = index == providerW.selectedIndex ? AppAssets.profileFillIcon : AppAssets.profileUnFillIcon;
        break;
      default:
        displayIcon = iconPath;
    }

    return GestureDetector(
      onTap: () {
        _onItemTapped(index);
      },
      child: CustomBottomNavBarItem(icon: displayIcon, isSelected: providerW.selectedIndex == index, isLargeScreen: isLargeScreen),
    );
  }
}
