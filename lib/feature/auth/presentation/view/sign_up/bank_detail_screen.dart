import 'package:Captain/core/constants/app_imports.dart';

class BankDetailScreen extends StatefulWidget {
  final bool isFromProfile;

  const BankDetailScreen({super.key, required this.isFromProfile});

  @override
  State<BankDetailScreen> createState() => _BankDetailScreenState();
}

class _BankDetailScreenState extends State<BankDetailScreen>  {
  final bankNameController = TextEditingController();
  final holderNameController = TextEditingController();
  final accountNumberController = TextEditingController();
  final branchNameController = TextEditingController();
  final ifscController = TextEditingController();
  final bankNameFocusNode = FocusNode();
  final holderNameFocusNode = FocusNode();
  final accountNumberFocusNode = FocusNode();
  final branchNameFocusNode = FocusNode();
  final ifscCodeFocusNode = FocusNode();
  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    if (widget.isFromProfile) {
      bankNameController.text = "Demo Bank";
      holderNameController.text = "Demo Holder";
      accountNumberController.text = "100101020121";
      branchNameController.text = "Demo Branch";
      ifscController.text = "12534";
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: () {
        bankNameFocusNode.unfocus();
        branchNameFocusNode.unfocus();
        accountNumberFocusNode.unfocus();
        ifscCodeFocusNode.unfocus();
        holderNameFocusNode.unfocus();
      },
      child: Scaffold(
        appBar: CustomAppBar(title: widget.isFromProfile ? AppString.bankDetail : ''),
        body: ResponsiveBuilder(
          builder: (context, sizingInformation) {
            final isLargeScreen = sizingInformation.isTablet || sizingInformation.isDesktop;
            final horizontalPadding = isLargeScreen ? MediaQuery.of(context).size.width * 0.15 : 20.w;
            final maxWidth = sizingInformation.isDesktop ? 900.w : 600.w;

            return Align(
              alignment: isLargeScreen ? AlignmentGeometry.center : AlignmentGeometry.topLeft,
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: maxWidth),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        padding: EdgeInsets.only(left: horizontalPadding, right: horizontalPadding),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if(!widget.isFromProfile) ...[
                              Text(
                                AppString.bankDetail,
                                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                                  fontSize: isLargeScreen ? 42.sp : 28.sp,
                                  color: AppTheme.whiteColor,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Gap(sizingInformation.isDesktop ? 20.h : 10.h),
                              Text(
                                AppString.documentVerificationDesc,
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  fontSize: isLargeScreen ? 28.sp : 18.sp,
                                  color: AppTheme.greyLightHoverColor,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Gap(20.h),
                            ],
                            Text(
                              AppString.bankName,
                              style: textTheme.titleLarge?.copyWith(
                                fontSize: isLargeScreen ? 28.sp : 18.sp,
                                color: AppTheme.whiteColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Gap(isLargeScreen ? 20.h : 10.h),
                            CustomTextFormField(
                              controller: bankNameController,
                              hintText: AppString.enterBankName,
                              focusNode: bankNameFocusNode,
                            ),
                            Gap(20.h),
                            Text(
                              AppString.holderName,
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontSize: isLargeScreen ? 28.sp : 18.sp,
                                color: AppTheme.whiteColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Gap(10.h),
                            CustomTextFormField(
                              controller: holderNameController,
                              hintText: AppString.enterHolderName,
                              focusNode: holderNameFocusNode,
                            ),
                            Gap(20.h),

                            Text(
                              AppString.accountNumber,
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontSize: isLargeScreen ? 28.sp : 18.sp,
                                color: AppTheme.whiteColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Gap(10.h),
                            CustomTextFormField(
                              keyboardType: TextInputType.number,
                              controller: accountNumberController,
                              hintText: AppString.enterAccountNumber,
                              focusNode: accountNumberFocusNode,
                            ),
                            Gap(20.h),

                            Text(
                              AppString.branchName,
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontSize: isLargeScreen ? 28.sp : 18.sp,
                                color: AppTheme.whiteColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Gap(10.h),
                            CustomTextFormField(
                              controller: branchNameController,
                              hintText: AppString.enterBranchName,
                              focusNode: branchNameFocusNode,
                            ),
                            Gap(20.h),

                            Text(
                              AppString.ifscCode,
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontSize: isLargeScreen ? 28.sp : 18.sp,
                                color: AppTheme.whiteColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Gap(10.h),
                            CustomTextFormField(
                              controller: ifscController,
                              hintText: AppString.enterIfscCode,
                              focusNode: ifscCodeFocusNode,
                            ),

                            Gap(30.h),
                          ],
                        ),
                      ),
                    ),

                    // Get Started Button
                    Center(
                      child: CustomButton(
                        margin: EdgeInsets.only(left: horizontalPadding, right: horizontalPadding, top: 10),
                        width: isLargeScreen ? MediaQuery.of(context).size.width / 1.5 : MediaQuery.of(context).size.width,
                        textStyle: textTheme.headlineMedium!.copyWith(fontSize: isLargeScreen ? 28.sp : 16.sp, color: AppTheme.textPrimaryColor),
                        onPressed: widget.isFromProfile
                            ? () {
                                context.pop();
                              }
                            : () {
                                // if (formKey.currentState!.validate()) {
                                context.goNamed(Routes.homeScreen.name, queryParameters: {AppConstants.isFromProfile: 'false'});
                                // }
                              },
                        text: widget.isFromProfile ? AppString.update : AppString.submit,
                      ),
                    ),

                    Gap(MediaQuery.of(context).viewPadding.bottom + 20),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  void dispose() {
    bankNameController.dispose();
    holderNameController.dispose();
    accountNumberController.dispose();
    branchNameController.dispose();
    ifscController.dispose();

    bankNameFocusNode.dispose();
    branchNameFocusNode.dispose();
    accountNumberFocusNode.dispose();
    ifscCodeFocusNode.dispose();
    holderNameFocusNode.dispose();
    super.dispose();
  }
}
