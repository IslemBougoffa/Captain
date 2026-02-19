import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:Captain/core/common/widgets/custom_text_form_field.dart';
import 'package:Captain/core/common/widgets/language_button.dart';
import 'package:Captain/core/common/widgets/responsive_widget.dart';
import 'package:Captain/core/constants/app_assets.dart';
import 'package:Captain/core/constants/app_string.dart';
import 'package:Captain/core/routes/routes_name.dart';
import 'package:Captain/core/theme/app_theme.dart';
import 'package:Captain/core/common/widgets/custom_button.dart';
import 'package:Captain/feature/auth/presentation/provider/auth_provider.dart';
import 'package:Captain/feature/auth/presentation/view/widget/social_button_widget.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();

  bool isPasswordHidden = true;

  ////////////////////////////
  // void _showLanguageDialog(BuildContext context) {
  //   showDialog(
  //     context: context,
  //     builder: (_) => AlertDialog(
  //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  //       backgroundColor: Colors.white,
  //       title: Text("Langues".tr()),
  //       content: Column(
  //         mainAxisSize: MainAxisSize.min,
  //         children: [
  //           ListTile(
  //             title: const Text("العربية", textAlign: TextAlign.center),
  //             trailing: const Text("🇸🇦"),
  //             onTap: () async {
  //               await context.setLocale(const Locale('ar'));
  //               if (context.mounted) Navigator.pop(context);
  //             },
  //           ),
  //           ListTile(
  //             title: const Text("Français", textAlign: TextAlign.center),
  //             trailing: const Text("🇫🇷"),
  //             onTap: () async {
  //               await context.setLocale(const Locale('fr'));
  //               if (context.mounted) Navigator.pop(context);
  //             },
  //           ),
  //           ListTile(
  //             title: Text("Anglais".tr(), textAlign: TextAlign.center),
  //             trailing: const Text("EN"),
  //             onTap: () async {
  //               await context.setLocale(const Locale('en'));
  //               if (!context.mounted) return;
  //               Navigator.pop(context);
  //             },
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AuthenticationProvider>(
      context,
      listen: false,
    );
    return GestureDetector(
      onTap: () {
        provider.emailFocusNode.unfocus();
      },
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
              final screenWidth = MediaQuery.of(context).size.width;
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
                    child: Form(
                      key: formKey,
                      child: Column(
                        mainAxisAlignment: isLargeScreen
                            ? MainAxisAlignment.center
                            : MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppString.logIn,
                            style: Theme.of(context).textTheme.displayMedium
                                ?.copyWith(
                                  fontSize: isLargeScreen ? 42.sp : 28.sp,
                                  color: AppTheme.whiteColor,
                                  fontWeight: FontWeight.w500,
                                ),
                          ),
                          //////////////
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: const [LanguageButton()],
                          ),

                          Gap(sizingInformation.isDesktop ? 20.h : 10.h),
                          Text(
                            AppString.logIn,
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(
                                  fontSize: isLargeScreen ? 30.sp : 18.sp,
                                  color: AppTheme.greyLightHoverColor,
                                  fontWeight: FontWeight.w500,
                                ),
                          ),
                          Gap(30.h),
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
                            controller: provider.emailController,
                            hintText: AppString.enterYourEmail,
                            prefixSvgAsset: AppAssets.emailIcon,
                            prefixActiveColor: AppTheme.whiteColor,
                            focusNode: provider.emailFocusNode,
                            keyboardType: TextInputType.emailAddress,
                          ),
                          Gap(isLargeScreen ? 20.h : 10.h),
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

                          ///Mot De Passe
                          CustomTextFormField(
                            controller: provider.loginpasswordController,
                            hintText: AppString.yourMotDePasse,
                            prefixSvgAsset: AppAssets.lockIcon,
                            prefixActiveColor: AppTheme.whiteColor,
                            keyboardType: TextInputType.visiblePassword,
                            focusNode: provider.loginpasswordFocusNode,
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
                          Gap(50.h),
                          Center(
                            child: CustomButton(
                              width: isLargeScreen
                                  ? screenWidth / 1.4
                                  : screenWidth,
                              textStyle: Theme.of(context)
                                  .textTheme
                                  .headlineMedium!
                                  .copyWith(
                                    fontSize: isLargeScreen ? 30.sp : 16.sp,
                                    color: AppTheme.textPrimaryColor,
                                  ),
                              onPressed: () async {
                                if (!formKey.currentState!.validate()) return;

                                final ok = await provider.login();
                                if (!context.mounted) return;

                                if (ok) {
                                  context.goNamed(Routes.homeScreen.name);
                                } else {
                                  // errorMessage موجود في provider
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(provider.errorMessage),
                                    ),
                                  );
                                }
                              },
                              text: AppString.login,
                            ),
                          ),
                          Gap(20.h),
                          Center(
                            child: RichText(
                              textAlign: TextAlign.center,
                              text: TextSpan(
                                text: AppString.donHaveAnAccount,
                                style: Theme.of(context).textTheme.titleLarge
                                    ?.copyWith(
                                      color: AppTheme.whiteColor,
                                      fontSize: isLargeScreen ? 25.sp : 18.sp,
                                    ),
                                children: [
                                  TextSpan(
                                    text: AppString.signUp,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleLarge
                                        ?.copyWith(
                                          color: AppTheme.primaryColor,
                                          fontSize: isLargeScreen
                                              ? 25.sp
                                              : 18.sp,
                                        ),
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () {
                                        context.goNamed(
                                          Routes.signUpScreen.name,
                                        );
                                      },
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Gap(30.h),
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
                                  style: Theme.of(context)
                                      .textTheme
                                      .displayMedium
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
                          SocialButtonWidget(
                            isLargeScreen: isLargeScreen,
                            appleOnTap: () {},
                            googleOnTap: () {},
                          ),
                          Gap(30.h),
                        ],
                      ),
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
