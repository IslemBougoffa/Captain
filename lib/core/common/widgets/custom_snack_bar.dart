import 'package:elegant_notification/elegant_notification.dart';
import 'package:elegant_notification/resources/arrays.dart';
import 'package:Captain/core/constants/app_imports.dart';

class CommonSnackBar {
  static void successSnackBar({required String message, required BuildContext context}) {
    _commonSnackBarData(borderColor: AppTheme.successSnackBarColor, message: message, context: context, icon: AppAssets.successfulIcon);
  }

  static void failSnackBar({required String message, required BuildContext context}) {
    _commonSnackBarData(borderColor: AppTheme.pinkColor, message: message, context: context, icon: AppAssets.failIcon);
  }

  static void noInternetSnackBar({required BuildContext context}) {
    _commonSnackBarData(
      borderColor: AppTheme.pinkColor,
      message: AppString.noInternetConnection,
      context: context,
      icon: AppAssets.noInternetConnectionIcon,
    );
  }

  static void _commonSnackBarData({required Color borderColor, required String message, required BuildContext context, required String icon}) {
    ElegantNotification.success(
      width: 0.9.sw,
      height: 56.h,
      position: Alignment.topCenter,
      animation: AnimationType.fromTop,
      verticalDividerColor: Colors.transparent,
      description: SizedBox.shrink(),
      shadow: BoxShadow(color: AppTheme.blackColor.withValues(alpha: 0.2), blurRadius: 24, offset: Offset(0, 12)),
      border: Border(
        left: BorderSide(color: borderColor, width: 8.w),
      ),
      title: Text(
        message,
        style: Theme.of(context).textTheme.labelLarge!.copyWith(fontSize: 14, fontWeight: FontWeight.w500, color: AppTheme.whiteColor),
      ),
      icon: SvgPicture.asset(icon),
      autoDismiss: true,
      verticalDividerWidth: 0,
      displayCloseButton: false,
      showProgressIndicator: false,
      toastDuration: Duration(milliseconds: 3000),
      background: AppTheme.greyLightColor,
    ).show(context);
  }
}
