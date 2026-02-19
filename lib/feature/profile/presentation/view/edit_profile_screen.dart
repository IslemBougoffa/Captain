import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:Captain/core/common/widgets/custom_appbar.dart';
import 'package:Captain/core/common/widgets/custom_button.dart';
import 'package:Captain/core/common/widgets/custom_select_image_dialog.dart';
import 'package:Captain/core/common/widgets/custom_text_form_field.dart';
import 'package:Captain/core/constants/app_assets.dart';
import 'package:Captain/core/constants/app_string.dart';
import 'package:Captain/core/theme/app_theme.dart';
import 'package:Captain/feature/profile/presentation/provider/profile_provider.dart';
import 'package:provider/provider.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProfileProvider>(context, listen: false);
    final isTablet = MediaQuery.of(context).size.shortestSide > 600;

    return GestureDetector(
      onTap: () => provider.unfocusAllFields(),
      child: Scaffold(
        appBar: CustomAppBar(title: AppString.editProfile),
        body: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: isTablet ? 70.w : 20.w,
              vertical: 20.h,
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 700.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Consumer<ProfileProvider>(
                          builder: (context, provider, _) {
                            final image = provider.profileImage;
                            return Container(
                              height: isTablet ? 150.h : 120.h,
                              width: isTablet ? 150.h : 120.h,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    blurRadius: 2,
                                    color: AppTheme.blackColor.withValues(
                                      alpha: 0.3,
                                    ),
                                  ),
                                ],
                              ),
                              child: ClipOval(
                                child: image != null
                                    ? Image.file(
                                        image,
                                        fit: BoxFit.cover,
                                        errorBuilder: (_, __, ___) =>
                                            const Icon(Icons.person),
                                      )
                                    : const Icon(Icons.person, size: 60),
                              ),
                            );
                          },
                        ),
                        GestureDetector(
                          onTap: () {
                            showModalBottomSheet(
                              context: context,
                              builder: (context) {
                                return CustomSelectImageDialog(
                                  onTapCamera: () {
                                    provider.pickImage(ImageSource.camera);
                                    context.pop();
                                  },
                                  onTapGallery: () {
                                    provider.pickImage(ImageSource.gallery);
                                    context.pop();
                                  },
                                );
                              },
                            );
                          },
                          child: Container(
                            height: isTablet ? 150.h : 120.h,
                            width: isTablet ? 150.h : 120.h,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.black.withValues(alpha: 0.3),
                            ),
                            child: Center(
                              child: SvgPicture.asset(
                                AppAssets.cameraIcon,
                                height: 30.h,
                                width: 30.h,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Gap(30.h),

                  /// Name
                  Text(
                    AppString.name,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontSize: isTablet ? 25.sp : 18.sp,
                      color: AppTheme.whiteColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Gap(isTablet ? 20.h : 10.h),
                  CustomTextFormField(
                    controller: provider.nameController,
                    hintText: AppString.enterYourName,
                    prefixSvgAsset: AppAssets.personIcon,
                    prefixActiveColor: AppTheme.whiteColor,
                    focusNode: provider.nameFocusNode,
                  ),
                  Gap(isTablet ? 30.h : 20.h),

                  /// Email
                  Text(
                    AppString.email,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontSize: isTablet ? 25.sp : 18.sp,
                      color: AppTheme.whiteColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Gap(isTablet ? 20.h : 10.h),
                  CustomTextFormField(
                    controller: provider.emailController,
                    hintText: AppString.enterYourEmail,
                    prefixSvgAsset: AppAssets.emailIcon,
                    prefixActiveColor: AppTheme.whiteColor,
                    keyboardType: TextInputType.emailAddress,
                    focusNode: provider.emailFocusNode,
                  ),
                  Gap(isTablet ? 30.h : 20.h),

                  /// Phone Number
                  Text(
                    AppString.phoneNumber,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontSize: isTablet ? 25.sp : 18.sp,
                      color: AppTheme.whiteColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Gap(isTablet ? 20.h : 10.h),
                  CustomTextFormField(
                    controller: provider.phoneNumberController,
                    hintText: AppString.enterYourPhoneNumber,
                    prefixSvgAsset: AppAssets.phoneIcon,
                    prefixActiveColor: AppTheme.whiteColor,
                    keyboardType: TextInputType.number,
                    focusNode: provider.phoneNumberFocusNode,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(10),
                    ],
                  ),
                  Gap(isTablet ? 30.h : 20.h),

                  /// Date of Birth
                  Text(
                    AppString.dateOfBirth,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontSize: isTablet ? 25.sp : 18.sp,
                      color: AppTheme.whiteColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Gap(isTablet ? 20.h : 10.h),
                  CustomTextFormField(
                    readOnly: true,
                    controller: provider.birthController,
                    hintText: AppString.selectDate,
                    prefixSvgAsset: AppAssets.calenderIcon,
                    prefixActiveColor: AppTheme.whiteColor,
                    focusNode: provider.birthFocusNode,
                    onTap: () async {
                      provider.unfocusAllFields();
                      DateTime? pickedDate = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(1900),
                        lastDate: DateTime.now(),
                        builder: (context, child) {
                          return Theme(
                            data: AppTheme.darkTheme.copyWith(
                              colorScheme: AppTheme.darkTheme.colorScheme
                                  .copyWith(
                                    primary: AppTheme.primaryColor,
                                    onPrimary: AppTheme.whiteColor,
                                    surface: AppTheme.backgroundColor,
                                    onSurface: AppTheme.whiteColor,
                                  ),
                              textButtonTheme: TextButtonThemeData(
                                style: TextButton.styleFrom(
                                  foregroundColor: AppTheme.primaryColor,
                                ),
                              ),
                            ),
                            child: child!,
                          );
                        },
                      );

                      if (pickedDate != null) {
                        provider.birthController.text =
                            "${pickedDate.day.toString().padLeft(2, '0')}/${pickedDate.month.toString().padLeft(2, '0')}/${pickedDate.year}";
                      }
                    },
                  ),
                  Gap(isTablet ? 30.h : 20.h),

                  /// Gender
                  Text(
                    AppString.gender,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontSize: isTablet ? 25.sp : 18.sp,
                      color: AppTheme.whiteColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Gap(isTablet ? 20.h : 10.h),
                  Consumer<ProfileProvider>(
                    builder: (context, providers, child) {
                      return Row(
                        spacing: 10,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: providers.genders.map((gender) {
                          final bool isSelected =
                              providers.selectedGender == gender;
                          return Flexible(
                            child: CustomButton(
                              onPressed: () => providers.selectGender(gender),
                              backgroundColor: AppTheme.greyLightColor,
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      height: 20.h,
                                      width: 20.h,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: AppTheme.yellowLight,
                                      ),
                                      child: Container(
                                        margin: EdgeInsets.all(2),
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: isSelected
                                              ? AppTheme.primaryColor
                                              : AppTheme.greyLightColor,
                                          border: Border.all(
                                            color: AppTheme.greyLightColor,
                                            width: 1.5,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Gap(8.w),
                                    Text(
                                      gender,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge
                                          ?.copyWith(
                                            color: isSelected
                                                ? AppTheme.whiteColor
                                                : AppTheme.greyDarkColor,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      );
                    },
                  ),
                  Gap(40.h),
                ],
              ),
            ),
          ),
        ),
        bottomNavigationBar: Padding(
          padding: EdgeInsets.fromLTRB(
            isTablet ? MediaQuery.of(context).size.width * 0.2 : 20.w,
            10.sp,
            isTablet ? MediaQuery.of(context).size.width * 0.2 : 20.w,
            isTablet
                ? MediaQuery.of(context).viewPadding.bottom + 40.h
                : MediaQuery.of(context).viewPadding.bottom + 20.h,
          ),

          child: CustomButton(
            onPressed: () {},
            text: AppString.update,
            fontSize: isTablet ? 30.sp : 16.sp,
            height: isTablet ? 70 : 60,
          ),
        ),
      ),
    );
  }
}
