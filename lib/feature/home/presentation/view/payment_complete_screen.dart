import 'package:Captain/core/constants/app_imports.dart';
import 'package:qr_flutter/qr_flutter.dart';

class PaymentCompleteScreen extends StatelessWidget {
  const PaymentCompleteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: AppString.paymentComplete),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Image.asset(AppAssets.smoothPainterImage, width: 280.w, height: 240.h),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '₹220',
                      style: Theme.of(context).textTheme.displayMedium?.copyWith(
                        color: AppTheme.greenColor,
                        fontWeight: FontWeight.w600,
                        fontSize: 48.sp,
                      ),
                    ),
                    Gap(2.h),
                    Text(
                      AppString.amountToCollected,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppTheme.greyDarkColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Gap(20.h),
            Container(
              padding: EdgeInsets.all(10.r),
              decoration: BoxDecoration(
                color: AppTheme.pinkColor,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Row(
                spacing: 10.w,
                children: [
                  SvgPicture.asset(AppAssets.infoCircleIcon),
                  Expanded(
                    child: Text(
                      AppString.alertMessage,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppTheme.redColor),
                    ),
                  ),
                ],
              ),
            ),
            Gap(30.h),
            Container(
              padding: EdgeInsets.all(20.r),
              decoration: BoxDecoration(
                color: AppTheme.greyLightColor,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Column(
                children: [
                  QrImageView(
                    data: 'payment://qr-code',
                    version: QrVersions.auto,
                    size: 180.r,
                    backgroundColor: AppTheme.whiteColor,
                    padding: EdgeInsets.zero,
                  ),
                  Gap(20.h),
                  CustomButton(
                    onPressed: () {},
                    text: AppString.generateQrCode,
                    backgroundColor: AppTheme.greyDarkColor,
                    textColor: AppTheme.whiteColor,
                  ),
                ],
              ),
            ),
            Gap(50.h),
            Row(
              children: [
                Expanded(child: Divider(color: AppTheme.greyNormalHoverColor)),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.r),
                  child: Text(
                    AppString.or,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppTheme.greyNormalHoverColor),
                  ),
                ),
                Expanded(child: Divider(color: AppTheme.greyNormalHoverColor)),
              ],
            ),
            Gap(20.h),
            CustomButton(
              onPressed: () {
                context.pushNamed(Routes.orderCompleteScreen.name);
              },
              text: AppString.collectedCash,
            ),
          ],
        ),
      ),
    );
  }
}
