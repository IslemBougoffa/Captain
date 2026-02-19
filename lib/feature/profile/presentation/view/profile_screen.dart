import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:Captain/core/common/widgets/responsive_widget.dart';
import 'package:Captain/core/constants/app_assets.dart';
import 'package:Captain/core/constants/app_constants.dart';
import 'package:Captain/core/constants/app_imports.dart';
import 'package:Captain/core/constants/app_string.dart';
import 'package:Captain/core/routes/routes_name.dart';
import 'package:Captain/core/theme/app_theme.dart';
import 'package:Captain/core/common/widgets/custom_dialogue_widget.dart';
import 'package:Captain/feature/profile/presentation/view/widget/profile_tab_widget.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ResponsiveBuilder(
          builder: (context, sizingInformation) {
            bool isLargeScreen =
                sizingInformation.isTablet || sizingInformation.isDesktop;
            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20.0.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Gap(MediaQuery.of(context).viewPadding.top + 100.h),
                  Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.topCenter,
                    children: [
                      Container(
                        width: MediaQuery.of(context).size.width,
                        padding: EdgeInsets.only(top: 70.h, bottom: 20.h),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: AppTheme.greyLightColor,
                        ),
                        child: Column(
                          children: [
                            Gap(20.h),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  "Rehman Kunda",
                                  style: Theme.of(context).textTheme.titleLarge
                                      ?.copyWith(
                                        fontSize: isLargeScreen ? 28.sp : 18.sp,
                                        color: AppTheme.whiteColor,
                                      ),
                                ),
                                Gap(isLargeScreen ? 6.h : 2.h),
                                Text(
                                  "rehman@yahoo.com",
                                  style: Theme.of(context)
                                      .textTheme
                                      .displayLarge
                                      ?.copyWith(
                                        fontSize: isLargeScreen ? 24.sp : 14.sp,
                                        color: AppTheme.greyLightHoverColor,
                                      ),
                                ),
                                Gap(30.h),
                                ProfileTabWidget(
                                  name: AppString.editProfile,
                                  onTap: () {
                                    context.pushNamed(
                                      Routes.editProfileScreen.name,
                                    );
                                  },
                                  showDivider: true,
                                ),
                                ProfileTabWidget(
                                  name: AppString.wallet,
                                  onTap: () {
                                    context.pushNamed(Routes.walletScreen.name);
                                  },
                                  showDivider: true,
                                ),
                                ProfileTabWidget(
                                  name: AppString.documentRegistration,
                                  onTap: () {
                                    context.pushNamed(
                                      Routes.documentVerificationScreen.name,
                                      queryParameters: {
                                        AppConstants.isFromProfile: 'true',
                                      },
                                    );
                                  },
                                  showDivider: true,
                                ),
                                ProfileTabWidget(
                                  name: AppString.vehicleRegistration,
                                  onTap: () {
                                    context.pushNamed(
                                      Routes.vehicleRegistrationScreen.name,
                                      queryParameters: {
                                        AppConstants.isFromProfile: 'true',
                                      },
                                    );
                                  },
                                  showDivider: true,
                                ),
                                ProfileTabWidget(
                                  name: AppString.bankDetails,
                                  onTap: () {
                                    context.pushNamed(
                                      Routes.bankDetailScreen.name,
                                      queryParameters: {
                                        AppConstants.isFromProfile: 'true',
                                      },
                                    );
                                  },
                                  showDivider: true,
                                ),
                                ProfileTabWidget(
                                  name: AppString.privacyPolicy,
                                  onTap: () {
                                    context.pushNamed(
                                      Routes.privacyPolicyScreen.name,
                                    );
                                  },
                                  showDivider: true,
                                ),
                                ProfileTabWidget(
                                  name: AppString.contactUs,
                                  onTap: () {
                                    context.pushNamed(
                                      Routes.contactUsScreen.name,
                                    );
                                  },
                                  showDivider: false,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      // Profile Circle
                      Positioned(
                        top: -55.h,
                        child: Container(
                          height: 120.h,
                          width: 120.h,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppTheme.backgroundColor,
                              width: 2,
                            ),
                            image: DecorationImage(
                              image: NetworkImage(
                                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTFvDoY9f33tMM-TI3-8615aaivmuBWat6qMg&s',
                              ),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Gap(isLargeScreen ? 30.h : 20.h),
                  Text(
                    AppString.alertZone,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontSize: isLargeScreen ? 34.sp : 24.sp,
                      color: AppTheme.redColor,
                    ),
                  ),
                  Gap(isLargeScreen ? 20.h : 10.h),
                  Container(
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: AppTheme.pinkColor,
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 0.w),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Gap(20.h),
                          ProfileTabWidget(
                            name: AppString.deleteAccount,
                            onTap: () {
                              showDialog(
                                context: context,
                                builder: (context) => CustomDialogueWidget(
                                  title: AppString.deleteTitle,
                                  description: AppString.deleteDescription,
                                  imageAsset: AppAssets.deleteAccountImage,
                                  primaryButtonText: "Delete",
                                  onPrimaryPressed: () {
                                    Provider.of<BottomBarProvider>(
                                      context,
                                      listen: false,
                                    ).onItemTapped(0);

                                    context.goNamed(Routes.loginScreen.name);
                                  },
                                  secondaryButtonText: AppString.back,
                                ),
                              );
                            },
                            showDivider: true,
                            textColor: AppTheme.redColor,
                            showBackArrow: false,
                          ),
                          ProfileTabWidget(
                            name: AppString.logout,
                            onTap: () {
                              showDialog(
                                context: context,
                                builder: (context) => CustomDialogueWidget(
                                  title: AppString.logOutTitle,
                                  description: AppString.logoutDescription,
                                  imageAsset: AppAssets.logOutImage,
                                  primaryButtonText: "LogOut",
                                  onPrimaryPressed: () {
                                    Provider.of<BottomBarProvider>(
                                      context,
                                      listen: false,
                                    ).onItemTapped(0);
                                    context.goNamed(Routes.loginScreen.name);
                                  },
                                  secondaryButtonText: AppString.back,
                                ),
                              );
                            },
                            showDivider: false,
                            textColor: AppTheme.redColor,
                            showBackArrow: false,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Gap(200),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
