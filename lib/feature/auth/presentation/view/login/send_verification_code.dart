import 'package:Captain/core/constants/app_imports.dart';

class SendVerificationCodeScreen extends StatefulWidget {
  const SendVerificationCodeScreen({super.key});

  @override
  State<SendVerificationCodeScreen> createState() => _SendVerificationCodeScreenState();
}

class _SendVerificationCodeScreenState extends State<SendVerificationCodeScreen>  {
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AuthenticationProvider>(context, listen: false);

    return GestureDetector(
      onTap: () {
        provider.emailPhoneFocusNode.unfocus();
      },
      child: Scaffold(
        appBar: CustomAppBar(),
        body: ResponsiveBuilder(
          builder: (context, sizingInformation) {
            final isLargeScreen = sizingInformation.isTablet || sizingInformation.isDesktop;
            final horizontalPadding = isLargeScreen ? MediaQuery.of(context).size.width * 0.15 : 20.w;
            final maxWidth = sizingInformation.isDesktop ? 900.w : 600.w;
            final screenWidth = MediaQuery.of(context).size.width;
            return Align(
              alignment: isLargeScreen ? AlignmentGeometry.center : AlignmentGeometry.topLeft,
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
                      mainAxisAlignment: isLargeScreen ? MainAxisAlignment.center : MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header
                        Text(
                          AppString.verificationEmailPhoneNumber,
                          style: Theme.of(context).textTheme.displayMedium?.copyWith(
                            fontSize: isLargeScreen ? 34.sp : 24.sp,
                            color: AppTheme.whiteColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Gap(isLargeScreen ? 20.h : 16.h),

                        Text(
                          AppString.emailPhoneNumber,
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontSize: isLargeScreen ? 28.sp : 18.sp,
                            color: AppTheme.whiteColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Gap(isLargeScreen ? 20.h : 10.h),
                        CustomTextFormField(
                          controller: provider.emailPhoneController,
                          hintText: AppString.enterYourEmailPhone,
                          prefixSvgAsset: AppAssets.emailIcon,
                          prefixActiveColor: AppTheme.whiteColor,
                          focusNode: provider.emailPhoneFocusNode,
                          keyboardType: TextInputType.emailAddress,
                        ),
                        Gap(50.h),
                        Center(
                          child: CustomButton(
                            width: isLargeScreen ? screenWidth / 1.4 : screenWidth,
                            textStyle: Theme.of(
                              context,
                            ).textTheme.headlineMedium!.copyWith(fontSize: isLargeScreen ? 30.sp : 16.sp, color: AppTheme.textPrimaryColor),
                            onPressed: () {
                              if (formKey.currentState!.validate()) {
                                final userInput = provider.emailPhoneController.text.trim();
                                context.pushNamed(
                                  Routes.verifyOtpScreen.name,
                                  queryParameters: {AppConstants.otpInput: userInput},
                                );
                              }
                            },
                            text: AppString.sendOtp,
                          ),
                        ),
                      ],
                    ),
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
