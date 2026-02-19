import 'package:Captain/core/constants/app_imports.dart';
import 'package:pinput/pinput.dart';

class CustomerOtpVerification extends StatefulWidget {
  const CustomerOtpVerification({super.key});

  @override
  State<CustomerOtpVerification> createState() => _CustomerOtpVerificationState();
}

class _CustomerOtpVerificationState extends State<CustomerOtpVerification> {
  final otpController = TextEditingController();
  final otpFocusNode = FocusNode();

  PinTheme _pinTheme({required Color borderColor, required bool isLargeScreen}) {
    return PinTheme(
      width: 60.h,
      height: 60.h,
      textStyle: TextStyle(fontSize: isLargeScreen ? 26.sp : 16.sp, color: AppTheme.whiteColor),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: borderColor, width: 2)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        otpFocusNode.unfocus();
      },
      child: Scaffold(
        appBar: CustomAppBar(),
        body: ResponsiveBuilder(
          builder: (context, sizingInformation) {
            final isLargeScreen = sizingInformation.isTablet || sizingInformation.isDesktop;
            final horizontalPadding = isLargeScreen ? MediaQuery.of(context).size.width * 0.15 : 20.w;
            final maxWidth = 500.w;

            return Align(
              alignment: isLargeScreen ? AlignmentGeometry.center : AlignmentGeometry.topLeft,
              child: SingleChildScrollView(
                padding: EdgeInsets.only(
                  left: horizontalPadding,
                  right: horizontalPadding,
                  bottom: 20.h,
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: maxWidth),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppString.enterPreetOTP,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontSize: isLargeScreen ? 34.sp : 24.sp,
                          color: AppTheme.whiteColor,
                        ),
                      ),
                      Gap(80.h),
                      Center(
                        child: Pinput(
                          length: 4,
                          controller: otpController,
                          focusNode: otpFocusNode,
                          autofocus: true,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          cursor: Container(height: 20.h, width: 1.w, color: AppTheme.primaryColor),
                          defaultPinTheme: _pinTheme(borderColor: AppTheme.greyLightColor, isLargeScreen: isLargeScreen),
                          focusedPinTheme: _pinTheme(borderColor: AppTheme.whiteColor, isLargeScreen: isLargeScreen),
                          errorTextStyle: Theme.of(context).textTheme.titleSmall?.copyWith(color: AppTheme.errorColor),
                          pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
                          errorPinTheme: PinTheme(
                            width: 60.h,
                            height: 60.h,
                            decoration: BoxDecoration(
                              border: Border.all(color: AppTheme.errorColor, width: 1),
                              borderRadius: BorderRadius.circular(16.r),
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) return "";
                            return null;
                          },
                          onCompleted: (value) {
                            if (value.length == 4) {
                              final provider = Provider.of<HomeProvider>(context, listen: false);
                              provider.verifyOtp();
                              FocusScope.of(context).unfocus();
                              context.pop();
                            }
                          },
                        ),
                      ),
                      Gap(25.h),
                      Center(
                        child: Text(
                            AppString.pleaseCustomerOTP,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 18.sp, color: AppTheme.greyDarkColor),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
