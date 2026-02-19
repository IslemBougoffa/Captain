import 'package:Captain/core/constants/app_imports.dart';

class SocialButtonWidget extends StatelessWidget {
  final bool isLargeScreen;
  final VoidCallback? appleOnTap;
  final VoidCallback? googleOnTap;

  const SocialButtonWidget({
    super.key,
    required this.isLargeScreen,
    required this.appleOnTap,
    required this.googleOnTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: CustomButton(
            onPressed: appleOnTap,
            backgroundColor: AppTheme.greyLightColor,
            child: IntrinsicWidth(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(
                    AppAssets.appleIcon,
                    fit: BoxFit.cover,
                    height: isLargeScreen ? 35.h : 24.h,
                  ),
                  Gap(isLargeScreen ? 12.w : 8.w),
                  Flexible(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        AppString.loginWithApple,
                        maxLines: 1,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontSize: isLargeScreen ? 20.sp : 16.sp,
                              color: AppTheme.greyNormalHoverColor,
                            ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        Gap(10.w),
        Expanded(
          child: CustomButton(
            onPressed: googleOnTap,
            backgroundColor: AppTheme.greyLightColor,
            child: IntrinsicWidth(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(
                    AppAssets.googleIcon,
                    fit: BoxFit.cover,
                    height: isLargeScreen ? 35.h : 24.h,
                  ),
                  Gap(isLargeScreen ? 12.w : 8.w),
                  Flexible(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        AppString.loginWithGoogle,
                        maxLines: 1,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontSize: isLargeScreen ? 20.sp : 16.sp,
                              color: AppTheme.greyNormalHoverColor,
                            ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
