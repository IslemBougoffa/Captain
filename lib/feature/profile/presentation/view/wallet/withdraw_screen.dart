import 'package:Captain/core/constants/app_imports.dart';

class WithdrawScreen extends StatefulWidget {
  const WithdrawScreen({super.key});

  @override
  State<WithdrawScreen> createState() => _WithdrawScreenState();
}

class _WithdrawScreenState extends State<WithdrawScreen> {
  final amountController = TextEditingController();
  final amountFocusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.shortestSide > 600;
    return GestureDetector(
      onTap: () {
        amountFocusNode.unfocus();
      },
      child: Scaffold(
        appBar: CustomAppBar(title: AppString.withdraw),
        body: ResponsiveBuilder(
          builder: (context, sizingInformation) {
            bool isLargeScreen =
                sizingInformation.isTablet || sizingInformation.isDesktop;
            return SingleChildScrollView(
              padding: EdgeInsetsGeometry.symmetric(
                horizontal: isLargeScreen ? 40.w : 20.w,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Gap(
                    isLargeScreen
                        ? MediaQuery.of(context).viewPadding.top + 30.h
                        : MediaQuery.of(context).viewPadding.top + 20.h,
                  ),
                  Container(
                    padding: EdgeInsets.all(15.r),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.r),
                      color: AppTheme.greyLightColor,
                    ),
                    child: Column(
                      children: [
                        bankDetailWidget(
                          title: AppString.bankDetails,
                          value: 'Global Bank',
                        ),
                        bankDetailWidget(
                          title: AppString.holderName,
                          value: 'Hassan Pratap Solanki',
                        ),
                        bankDetailWidget(
                          title: AppString.accountNumber,
                          value: '2038723739209',
                        ),
                        bankDetailWidget(
                          title: AppString.branchName,
                          value: 'Chandpole',
                        ),
                        bankDetailWidget(
                          title: AppString.ifscCode,
                          value: '1256 2635 9060',
                          showDivider: false,
                        ),
                      ],
                    ),
                  ),
                  Gap(20.h),
                  Text(
                    AppString.amount,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontSize: 18.sp,
                      color: AppTheme.whiteColor,
                    ),
                  ),
                  Gap(10.h),
                  CustomTextFormField(
                    controller: amountController,
                    hintText: AppString.enterAmount,
                    focusNode: amountFocusNode,
                    prefixSvgAsset: AppAssets.rupeeIcon,
                  ),
                  Gap(20.h),
                ],
              ),
            );
          },
        ),
        bottomNavigationBar: Padding(
          padding: EdgeInsets.fromLTRB(
            isTablet ? MediaQuery.of(context).size.width * 0.2 : 20.w,
            10.sp,
            isTablet ? MediaQuery.of(context).size.width * 0.2 : 20.w,
            isTablet
                ? MediaQuery.of(context).viewPadding.bottom + 40.h
                : MediaQuery.of(context).viewPadding.bottom + 20.h,
          ),

          child: CustomButton(
            onPressed: () {},
            text: AppString.withdraw,
            fontSize: isTablet ? 30.sp : 16.sp, height: isTablet ? 70 : 60,
          ),
        ),
      ),
    );
  }

  Widget bankDetailWidget({
    required String title,
    required String value,
    bool showDivider = true,
  }) {
    return Column(
      children: [
        Row(
          children: [
            Flexible(
              flex: 5,
              fit: FlexFit.tight,
              child: Text(
                title,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppTheme.greyLightHoverColor),
                softWrap: true,
              ),
            ),
            Flexible(
              flex: 6,
              fit: FlexFit.tight,
              child: Text(
                value,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppTheme.whiteColor,
                  fontSize: 18.sp,
                ),
                textAlign: TextAlign.end,
                softWrap: true,
              ),
            ),
          ],
        ),
        if (showDivider) ...[
          Gap(20.h),
          Divider(color: AppTheme.greyDarkColor),
          Gap(20.h),
        ],
      ],
    );
  }
}
