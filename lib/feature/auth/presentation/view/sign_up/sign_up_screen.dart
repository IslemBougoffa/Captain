import 'package:Captain/core/constants/app_imports.dart';
import 'package:Captain/feature/auth/presentation/view/sign_up/widget/vehicle_registration_widget/vehicle_card_widget.dart';
import 'package:Captain/feature/auth/presentation/view/widget/social_button_widget.dart';
import 'package:get_it/get_it.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final formKey = GlobalKey<FormState>();

  bool isPasswordHidden = true;

  @override
  Widget build(BuildContext context) {
    // final provider = Provider.of<AuthenticationProvider>(
    //   context,
    //   listen: false,
    // );
    final provider = GetIt.instance<AuthenticationProvider>();


    return GestureDetector(
      onTap: () => provider.unfocusAllFields(),
      child: Scaffold(
        body: SafeArea(
          child: ResponsiveBuilder(
            builder: (context, sizingInformation) {
              final isLargeScreen =
                  sizingInformation.isTablet || sizingInformation.isDesktop;

              final horizontalPadding = isLargeScreen
                  ? MediaQuery.of(context).size.width * 0.15
                  : 20.w;
              final maxWidth = sizingInformation.isDesktop ? 900.w : 600.w;

              return Align(
                alignment: isLargeScreen
                    ? AlignmentGeometry.center
                    : AlignmentGeometry.topLeft,
                child: SingleChildScrollView(
                  padding: EdgeInsets.only(
                    top: MediaQuery.of(context).viewPadding.top + 10.h,
                    left: horizontalPadding,
                    right: horizontalPadding,
                    bottom: 20.h,
                  ),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: maxWidth),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppString.signUp,
                          style: Theme.of(context).textTheme.displayMedium
                              ?.copyWith(
                                fontSize: isLargeScreen ? 42.sp : 28.sp,
                                color: AppTheme.whiteColor,
                                fontWeight: FontWeight.w500,
                              ),
                        ),
                        Gap(sizingInformation.isDesktop ? 20.h : 10.h),
                        Text(
                          AppString.loginDesc,
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(
                                fontSize: isLargeScreen ? 28.sp : 18.sp,
                                color: AppTheme.greyLightHoverColor,
                                fontWeight: FontWeight.w500,
                              ),
                        ),
                        Gap(20.h),

                        // Name Field
                        Text(
                          AppString.name,
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(
                                fontSize: isLargeScreen ? 28.sp : 18.sp,
                                color: AppTheme.whiteColor,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                        Gap(isLargeScreen ? 20.h : 10.h),
                        CustomTextFormField(
                          controller: provider.nameController,
                          hintText: AppString.enterYourName,
                          prefixSvgAsset: AppAssets.personIcon,
                          prefixActiveColor: AppTheme.whiteColor,
                          focusNode: provider.nameFocusNode,
                        ),
                        Gap(20.h),

                        // Email Field
                        Text(
                          AppString.email,
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(
                                fontSize: isLargeScreen ? 28.sp : 18.sp,
                                color: AppTheme.whiteColor,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                        Gap(isLargeScreen ? 20.h : 10.h),
                        CustomTextFormField(
                          controller: provider.signUpEmailController,
                          hintText: AppString.enterYourEmail,
                          prefixSvgAsset: AppAssets.emailIcon,
                          prefixActiveColor: AppTheme.whiteColor,
                          focusNode: provider.signUpEmailFocusNode,
                          keyboardType: TextInputType.emailAddress,
                        ),
                        Gap(20.h),

                        // Phone Field
                        Text(
                          AppString.phoneNumber,
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(
                                fontSize: isLargeScreen ? 28.sp : 18.sp,
                                color: AppTheme.whiteColor,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                        Gap(isLargeScreen ? 20.h : 10.h),
                        CustomTextFormField(
                          controller: provider.phoneNumberController,
                          hintText: AppString.enterYourPhoneNumber,
                          prefixSvgAsset: AppAssets.phoneIcon,
                          prefixActiveColor: AppTheme.whiteColor,
                          keyboardType: TextInputType.number,
                          focusNode: provider.phoneNumberFocusNode,
                        ),
                        Gap(20.h),


                        // Gender Field
                        // Text(
                        //   AppString.gender,
                        //   style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        //     fontSize: isLargeScreen ? 28.sp : 18.sp,
                        //     color: AppTheme.whiteColor,
                        //     fontWeight: FontWeight.w600,
                        //   ),
                        // ),
                        // Gap(isLargeScreen ? 20.h : 8.h),

                        // Consumer<AuthenticationProvider>(
                        //   builder: (context, providers, child) {
                        //     return Row(
                        //       spacing: 10,
                        //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        //       children: providers.genders.map((gender) {
                        //         final bool isSelected =
                        //             providers.selectedGender == gender;
                        //         return Flexible(
                        //           child: CustomButton(
                        //             onPressed: () =>
                        //                 providers.selectGender(gender),
                        //             backgroundColor: AppTheme.greyLightColor,
                        //             child: FittedBox(
                        //               fit: BoxFit.scaleDown,
                        //               child: Row(
                        //                 mainAxisAlignment:
                        //                     MainAxisAlignment.center,
                        //                 children: [
                        //                   Container(
                        //                     height: 20.h,
                        //                     width: 20.h,
                        //                     decoration: BoxDecoration(
                        //                       shape: BoxShape.circle,
                        //                       color: AppTheme.yellowLight,
                        //                     ),
                        //                     child: Container(
                        //                       margin: EdgeInsets.all(2),
                        //                       decoration: BoxDecoration(
                        //                         shape: BoxShape.circle,
                        //                         color: isSelected
                        //                             ? AppTheme.primaryColor
                        //                             : AppTheme.greyLightColor,
                        //                         border: Border.all(
                        //                           color:
                        //                               AppTheme.greyLightColor,
                        //                           width: 1.5,
                        //                         ),
                        //                       ),
                        //                     ),
                        //                   ),
                        //                   Gap(8.w),
                        //                   Text(
                        //                     gender,
                        //                     style: Theme.of(context)
                        //                         .textTheme
                        //                         .bodyLarge
                        //                         ?.copyWith(
                        //                           color: isSelected
                        //                               ? AppTheme.whiteColor
                        //                               : AppTheme.greyDarkColor,
                        //                         ),
                        //                   ),
                        //                 ],
                        //               ),
                        //             ),
                        //           ),
                        //         );
                        //       }).toList(),
                        //     );
                        //   },
                        // ),
                        Gap(20.h),
                        // Referral Field
                        Text(
                          AppString.motDePasse,
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(
                                fontSize: isLargeScreen ? 28.sp : 18.sp,
                                color: AppTheme.whiteColor,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                        Gap(isLargeScreen ? 20.h : 10.h),
                        CustomTextFormField(
                          controller: provider.passwordController,
                          hintText: AppString.yourMotDePasse,
                          prefixSvgAsset: AppAssets.lockIcon,
                          prefixActiveColor: AppTheme.whiteColor,
                          keyboardType: TextInputType.visiblePassword,
                          focusNode: provider.passwordFocusNode,
                          obscureText: isPasswordHidden,

                          suffixIcon: IconButton(
                            icon: Icon(
                              isPasswordHidden
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              color: AppTheme.greyLightHoverColor,
                            ),
                            onPressed: () {
                              setState(() {
                                isPasswordHidden = !isPasswordHidden;
                              });
                            },
                          ),
                        ),

                        Gap(20.h),

SizedBox(
  height: 164.h,
  child: Consumer<AuthenticationProvider>(
    builder: (context, provider, _) {
      final items = provider.suggestionsList.take(3).toList();

      return ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        padding: EdgeInsets.zero,
        separatorBuilder: (_, __) => Gap(15.w),
        itemBuilder: (context, index) {
          final suggestion = items[index];

          return GestureDetector(
            onTap: () => provider.selectVehicleType(index: index),
            child: VehicleCardWidget(
              name: suggestion.name,
              isSelected: provider.selectedVehicleType == index,
            ),
          );
        },
      );
    },
  ),
),
Gap(20.h),
                        // Terms
                        Row(
                          children: [
                            Consumer<AuthenticationProvider>(
                              builder: (context, controller, child) {
                                return GestureDetector(
                                  onTap: () =>
                                      controller.isAgree(!controller.isCheaked),
                                  child: Container(
                                    height: 20.h,
                                    width: 20.h,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(5.r),
                                      color: controller.isCheaked
                                          ? AppTheme.primaryColor
                                          : AppTheme.greyDarkColor,
                                      border: Border.all(
                                        color: controller.isCheaked
                                            ? AppTheme.primaryColor
                                            : AppTheme.greyDarkColor,
                                      ),
                                    ),
                                    child: Center(
                                      child: Icon(
                                        Icons.done,
                                        color: controller.isCheaked
                                            ? AppTheme.blackColor
                                            : AppTheme.greyDarkColor,
                                        size: 10,
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                            Gap(10.w),
                            Flexible(
                              child: Text(
                                AppString
                                    .agreeToTheTermsOfServiceAndPrivacyPolicy,
                                style: Theme.of(context).textTheme.displayMedium
                                    ?.copyWith(
                                      fontSize: isLargeScreen ? 18.sp : 12.sp,
                                      color: AppTheme.greyLightHoverColor,
                                    ),
                              ),
                            ),
                          ],
                        ),

                        Gap(50.h),

                        // Get Started Button
                        Center(
                          child: CustomButton(
                            height: isLargeScreen ? 70 : 60,
                            width: isLargeScreen
                                ? MediaQuery.of(context).size.width / 1.5
                                : MediaQuery.of(context).size.width,
                            textStyle: Theme.of(context)
                                .textTheme
                                .headlineMedium!
                                .copyWith(
                                  fontSize: isLargeScreen ? 28.sp : 16.sp,
                                  color: AppTheme.textPrimaryColor,
                                ),
                            onPressed: () async {
                              final ok = await provider.signUp();
                              if (!context.mounted) return;

                              if (ok) {
                                context.pushNamed(
                                  Routes.documentVerificationScreen.name,
                                  queryParameters: {
                                    AppConstants.isFromProfile: 'false',
                                  },
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(provider.errorMessage),
                                  ),
                                );
                              }
                            
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
                              // if (provider.selectedGender.isEmpty) {
                              //   CommonSnackBar.failSnackBar(message: 'Please select your gender.', context: context);
                              //   return;
                              // }
                              // if (!authProvider.isCheaked) {
                              //   CommonSnackBar.failSnackBar(message: 'Please agree to the Terms of Service and Privacy Policy.', context: context);
                              //   return;
                              // }
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////                    
                              context.pushNamed(
                                Routes.homeScreen.name,
                                queryParameters: {
                                  AppConstants.isFromProfile: 'false',
                                },
                              );
                            },
                            text: AppString.getStarted,
                          ),
                        ),
                        Gap(20.h),

                        // Already have account
                        Center(
                          child: RichText(
                            textAlign: TextAlign.center,
                            text: TextSpan(
                              text: AppString.alreadyHaveAnAccount,
                              style: Theme.of(context).textTheme.titleLarge
                                  ?.copyWith(
                                    color: AppTheme.whiteColor,
                                    fontSize: isLargeScreen ? 25.sp : 18.sp,
                                  ),
                              children: [
                                TextSpan(
                                  text: AppString.signIn,
                                  style: Theme.of(context).textTheme.titleLarge
                                      ?.copyWith(
                                        color: AppTheme.primaryColor,
                                        fontSize: isLargeScreen ? 25.sp : 18.sp,
                                      ),
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () {
                                      context.goNamed(Routes.loginScreen.name);
                                    },
                                ),
                              ],
                            ),
                          ),
                        ),
                        Gap(30.h),

                        // Continue with social
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Container(
                                height: 1,
                                color: AppTheme.greyNormalHoverColor,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10.w),
                              child: Text(
                                AppString.continueWith,
                                maxLines: 2,
                                textAlign: TextAlign.center,
                                style: Theme.of(context).textTheme.displayMedium
                                    ?.copyWith(
                                      fontSize: isLargeScreen ? 20.sp : 12.sp,
                                      color: AppTheme.greyNormalHoverColor,
                                    ),
                              ),
                            ),
                            Expanded(
                              child: Container(
                                height: 1,
                                color: AppTheme.greyNormalHoverColor,
                              ),
                            ),
                          ],
                        ),
                        Gap(30.h),

                        // Social login buttons
                        SocialButtonWidget(
                          isLargeScreen: isLargeScreen,
                          appleOnTap: () {},
                          googleOnTap: () {},
                        ),
                        Gap(MediaQuery.of(context).viewPadding.bottom + 20.h),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
