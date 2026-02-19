import 'package:Captain/core/constants/app_imports.dart';
import 'package:Captain/core/utils/utils.dart';
import 'package:pinput/pinput.dart';

class VerifyOtpScreen extends StatefulWidget {
  final String userInput;

  const VerifyOtpScreen({super.key, required this.userInput});

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<AuthenticationProvider>(context, listen: false).startCountdown();
    });
  }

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
    final provider = Provider.of<AuthenticationProvider>(context, listen: false);
    return GestureDetector(
      onTap: provider.unfocusAllFields,
      child: Scaffold(
        appBar: CustomAppBar(),
        body: ResponsiveBuilder(
          builder: (context, sizingInformation) {
            final isLargeScreen = sizingInformation.isTablet || sizingInformation.isDesktop;
            final horizontalPadding = isLargeScreen ? MediaQuery.of(context).size.width * 0.15 : 20.w;
            final maxWidth = 500.w; // Limit width for tablet

            return Align(
              alignment: isLargeScreen ? AlignmentGeometry.center : AlignmentGeometry.topLeft,
              child: SingleChildScrollView(
                padding: EdgeInsets.only(left: horizontalPadding, right: horizontalPadding, bottom: 20.h),
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: maxWidth),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header
                      Text(
                        AppString.enterVerificationCode,
                        style: Theme.of(context).textTheme.displayMedium?.copyWith(
                          fontSize: isLargeScreen ? 34.sp : 24.sp,
                          color: AppTheme.whiteColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Gap(isLargeScreen ? 20.h : 10.h),
                      Text(
                        '${AppString.otpDesc}${getMaskedInput(widget.userInput)}',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontSize: isLargeScreen ? 28.sp : 18.sp,
                          color: AppTheme.greyLightHoverColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Gap(40.h),

                      // OTP Input
                      Center(
                        child: Pinput(
                          length: 5,
                          controller: provider.otpController,
                          focusNode: provider.otpFocusNode,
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
                        ),
                      ),
                      Gap(20.h),

                      // Resend OTP
                      Center(
                        child: Consumer<AuthenticationProvider>(
                          builder: (context, otpProvider, child) {
                            return RichText(
                              textAlign: TextAlign.center,
                              text: TextSpan(
                                text: AppString.didNTReceiveTheEmail,
                                style: Theme.of(
                                  context,
                                ).textTheme.titleLarge?.copyWith(fontSize: isLargeScreen ? 20.sp : 16.sp, color: AppTheme.whiteColor),
                                children: [
                                  if (otpProvider.remainingSeconds == 0)
                                    TextSpan(
                                      text: " ${AppString.resendAgain}",
                                      style: Theme.of(
                                        context,
                                      ).textTheme.titleLarge?.copyWith(fontSize: isLargeScreen ? 22.sp : 16.sp, color: AppTheme.primaryColor),
                                      recognizer: TapGestureRecognizer()..onTap = () => otpProvider.resendOtp(),
                                    )
                                  else
                                    TextSpan(
                                      text: " ${otpProvider.remainingSeconds}s",
                                      style: Theme.of(
                                        context,
                                      ).textTheme.titleLarge?.copyWith(fontSize: isLargeScreen ? 22.sp : 16.sp, color: AppTheme.primaryColor),
                                    ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                      Gap(80.h),

                      // Verify Button
                      Center(
                        child: CustomButton(
                          width: isLargeScreen ? MediaQuery.of(context).size.width / 1.7 : MediaQuery.of(context).size.width,
                          textStyle: Theme.of(
                            context,
                          ).textTheme.headlineMedium!.copyWith(fontSize: isLargeScreen ? 30.sp : 16.sp, color: AppTheme.textPrimaryColor),
                          onPressed: () {
                            context.goNamed(Routes.homeScreen.name);
                          },
                          text: AppString.verify,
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
