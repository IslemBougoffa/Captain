import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:Captain/core/common/widgets/custom_appbar.dart';
import 'package:Captain/core/common/widgets/custom_button.dart';
import 'package:Captain/core/common/widgets/custom_text_form_field.dart';
import 'package:Captain/core/common/widgets/responsive_widget.dart';
import 'package:Captain/core/constants/app_assets.dart';
import 'package:Captain/core/constants/app_string.dart';
import 'package:Captain/core/theme/app_theme.dart';
import 'package:Captain/feature/profile/presentation/provider/profile_provider.dart';
import 'package:provider/provider.dart';

class ContactUsScreen extends StatefulWidget {
  const ContactUsScreen({super.key});

  @override
  State<ContactUsScreen> createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends State<ContactUsScreen> {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProfileProvider>(context, listen: false);
    return GestureDetector(
      onTap: () {
        provider.unfocusAllFields();
      },
      child: Scaffold(
        appBar: CustomAppBar(title: AppString.contactUs),
        body: ResponsiveBuilder(
          builder: (context, sizingInformation) {
            bool isLargeScreen = sizingInformation.isTablet || sizingInformation.isDesktop;
            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: isLargeScreen ? 40.h : 20.h),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(isLargeScreen ? 26.w : 16.w),
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: AppTheme.greyLightColor),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppString.address,
                          style: Theme.of(
                            context,
                          ).textTheme.titleLarge?.copyWith(color: AppTheme.whiteColor, fontSize: isLargeScreen ? 34.sp : 24.sp),
                        ),
                        Gap(isLargeScreen ? 20.h : 10.h),
                        Text(
                          "73,Meghana Apartments, Chichwad Mumbai - 384917",
                          style: Theme.of(
                            context,
                          ).textTheme.bodyLarge?.copyWith(color: AppTheme.greyLightHoverColor, fontSize: isLargeScreen ? 26.sp : 16.sp),
                        ),
                        Gap(20.h),
                        Divider(color: AppTheme.greyDarkColor),
                        Gap(20.h),
                        Text(
                          AppString.email,
                          style: Theme.of(
                            context,
                          ).textTheme.titleLarge?.copyWith(color: AppTheme.whiteColor, fontSize: isLargeScreen ? 34.sp : 24.sp),
                        ),
                        Gap(10.h),
                        Text(
                          "Support@Captain.Com",
                          style: Theme.of(
                            context,
                          ).textTheme.bodyLarge?.copyWith(color: AppTheme.greyLightHoverColor, fontSize: isLargeScreen ? 26.sp : 16.sp),
                        ),
                      ],
                    ),
                  ),
                  Gap(isLargeScreen ? 30.h : 20.h),
                  Text(
                    AppString.name,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontSize: isLargeScreen ? 28.sp : 18.sp,
                      color: AppTheme.whiteColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Gap(isLargeScreen ? 15.h : 10.h),
                  CustomTextFormField(
                    controller: provider.contactUsNameController,
                    hintText: AppString.enterYourName,
                    prefixSvgAsset: AppAssets.personIcon,
                    prefixActiveColor: AppTheme.whiteColor,
                    focusNode: provider.contactUsNameFocusNode,
                  ),
                  Gap(20.h),
                  Text(
                    AppString.email,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontSize: isLargeScreen ? 28.sp : 18.sp,
                      color: AppTheme.whiteColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Gap(isLargeScreen ? 15.h : 10.h),
                  CustomTextFormField(
                    controller: provider.contactUsEmailController,
                    hintText: AppString.enterYourEmail,
                    prefixSvgAsset: AppAssets.emailIcon,
                    prefixActiveColor: AppTheme.whiteColor,
                    focusNode: provider.contactUsEmailFocusNode,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  Gap(20.h),
                  Text(
                    AppString.phoneNumber,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontSize: isLargeScreen ? 28.sp : 18.sp,
                      color: AppTheme.whiteColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Gap(isLargeScreen ? 15.h : 10.h),
                  CustomTextFormField(
                    controller: provider.contactUsPhoneController,
                    hintText: AppString.enterYourPhoneNumber,
                    prefixSvgAsset: AppAssets.phoneIcon,
                    prefixActiveColor: AppTheme.whiteColor,
                    keyboardType: TextInputType.number,
                    focusNode: provider.contactUsPhoneFocusNode,
                  ),
                  Gap(20.h),
                  Text(
                    AppString.description,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontSize: isLargeScreen ? 28.sp : 18.sp,
                      color: AppTheme.whiteColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Gap(isLargeScreen ? 15.h : 10.h),
                  CustomTextFormField(
                    controller: provider.contactUsDescriptionController,
                    hintText: AppString.writeYourText,
                    prefixSvgAsset: null,
                    maxLines: 3,
                    prefixActiveColor: AppTheme.whiteColor,
                    focusNode: provider.contactUsDescriptionFocusNode,
                  ),
                ],
              ),
            );
          },
        ),
        bottomNavigationBar: ResponsiveBuilder(
          builder: (context, sizingInformation) {
            bool isLargeScreen = sizingInformation.isTablet || sizingInformation.isDesktop;
            return Padding(
              padding: EdgeInsets.fromLTRB( 20.0.w,10.0.w, 20.0.w,  MediaQuery.of(context).viewPadding.bottom + 20.h),
              child: CustomButton(
                onPressed: () {},
                text: AppString.sendMessage,
                fontSize: isLargeScreen ? 25.sp : 16.sp,
                height: isLargeScreen ? 70 : 60,
              ),
            );
          },
        ),
      ),
    );
  }
}
