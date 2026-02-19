import 'package:Captain/core/constants/app_imports.dart';
import 'package:Captain/feature/auth/presentation/view/widget/social_button_widget.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
  
  body: ResponsiveBuilder(

        builder: (BuildContext context, SizingInformation sizingInformation) {
          final isLargeScreen = sizingInformation.isTablet || sizingInformation.isDesktop;
          final screenWidth = MediaQuery.of(context).size.width;
          final horizontalPadding = isLargeScreen ? screenWidth * 0.1 : 20.w;

          return Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding, ),
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: sizingInformation.isDesktop ? 900.w : 600.w),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Gap(isLargeScreen ? 50.h : 30.h),
                    Image.asset(AppAssets.appLogo, fit: BoxFit.contain, width: isLargeScreen ? 500.w : 390.w),
                    Gap(isLargeScreen ? 40.h : 30.h),
                    Text(
                      AppString.welcomeDesc,
                      maxLines: 2,
                      textAlign: TextAlign.center,
                      style: Theme.of(
                        context,
                      ).textTheme.titleLarge?.copyWith(fontSize: isLargeScreen ? 30.sp : 20.sp, color: AppTheme.greyLightHoverColor, height: 1.4),
                    ),
                    Gap(isLargeScreen ? 60.h : 40.h),
                    CustomButton(
                      height: isLargeScreen ? 70 : 60,
                      width: double.infinity,
                      text: AppString.login,
                      textStyle: Theme.of(
                        context,
                      ).textTheme.headlineMedium!.copyWith(fontSize: isLargeScreen ? 26.sp : 16.sp, color: AppTheme.textPrimaryColor),
                      onPressed: () {
                        context.goNamed(Routes.loginScreen.name);
                      },
                    ),
                    Gap(isLargeScreen ? 30.h : 20.h),
                    CustomButton(
                      height: isLargeScreen ? 70 : 60,
                      width: double.infinity,
                      text: AppString.createAnAccount,
                      onPressed: () {
                        context.goNamed(Routes.signUpScreen.name);
                      },
                      backgroundColor: AppTheme.greyLightColor,
                      textStyle: Theme.of(
                        context,
                      ).textTheme.headlineMedium!.copyWith(fontSize: isLargeScreen ? 26.sp : 16.sp, color: AppTheme.whiteColor),
                    ),
                    Gap(isLargeScreen ? 50.h : 30.h),
                    Row(
                      children: [
                        Expanded(child: Container(height: 1, color: AppTheme.greyNormalHoverColor)),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8.w),
                          child: Text(
                            AppString.continueWith,
                            style: Theme.of(
                              context,
                            ).textTheme.displayMedium?.copyWith(fontSize: isLargeScreen ? 18.sp : 12.sp, color: AppTheme.greyNormalHoverColor),
                          ),
                        ),
                        Expanded(child: Container(height: 1, color: AppTheme.greyNormalHoverColor)),
                      ],
                    ),
                    Gap(isLargeScreen ? 40.h : 25.h),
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
    );
  }
}
