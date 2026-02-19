import 'package:Captain/feature/profile/presentation/provider/profile_provider.dart';
import 'package:Captain/core/constants/app_imports.dart';

class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProfileProvider>(context, listen: false);
    final isTablet = MediaQuery.of(context).size.shortestSide > 600;
    return Scaffold(
      appBar: CustomAppBar(title: AppString.wallet),
      body: ResponsiveBuilder(
        builder: (context, sizingInformation) {
          bool isLargeScreen = sizingInformation.isTablet || sizingInformation.isDesktop;
          return SingleChildScrollView(
            padding: EdgeInsetsGeometry.symmetric(horizontal: isLargeScreen ? 40.w : 20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Gap(isLargeScreen ? MediaQuery.of(context).viewPadding.top + 30.h : MediaQuery.of(context).viewPadding.top + 20.h),
                Text(
                  "₹ 2,025.99",
                  style: Theme.of(
                    context,
                  ).textTheme.displayMedium?.copyWith(color: AppTheme.whiteColor, fontSize: 48.sp, fontWeight: FontWeight.w600),
                ),
                Gap(isLargeScreen ? 10.h : 4.h),
                Text(
                  AppString.availableBalance,
                  style: Theme.of(
                    context,
                  ).textTheme.displayMedium?.copyWith(color: AppTheme.greyLightHoverColor, fontSize: isLargeScreen ? 24.sp : 14.sp),
                ),
                Gap(isLargeScreen ? 50.h : 30.h),
                Text(
                  AppString.history,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(color: AppTheme.whiteColor, fontSize: isLargeScreen ? 34.sp : 24.sp),
                ),
                Gap(isLargeScreen ? 20.h : 10.h),
                Container(
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(color: AppTheme.greyLightColor, borderRadius: BorderRadius.circular(10)),
                  child: ListView.separated(
                    padding: EdgeInsetsGeometry.symmetric(horizontal: isLargeScreen ? 25.w : 20.w, vertical: isLargeScreen ? 25.w : 20.h),
                    separatorBuilder: (context, index) => Gap(20),
                    itemCount: provider.dummyPrizeList.length,
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      final prize = provider.dummyPrizeList[index];
                      final isLast = index == provider.dummyPrizeList.length - 1;
                      return Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    prize.title,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleLarge?.copyWith(color: AppTheme.greyLightHoverColor, fontSize: isLargeScreen ? 28.sp : 18.sp),
                                  ),
                                  Gap(isLargeScreen ? 16.h : 6.h),
                                  Text(
                                    "ID: ${prize.id}",
                                    style: Theme.of(
                                      context,
                                    ).textTheme.displayLarge?.copyWith(color: AppTheme.greyLightHoverColor, fontSize: isLargeScreen ? 24.sp : 14.sp),
                                  ),
                                ],
                              ),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    "₹ ${prize.prize}",
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodyLarge?.copyWith(fontSize: isLargeScreen ? 26.sp : 16.sp, color: AppTheme.greyLightHoverColor),
                                  ),
                                  Gap(7.h),
                                  Text(
                                    prize.day,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.displayMedium?.copyWith(color: AppTheme.greyLightHoverColor, fontSize: isLargeScreen ? 22.sp : 12.sp),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          if (!isLast) ...[Gap(isLargeScreen ? 20.h : 10.h), Divider(color: AppTheme.greyDarkColor)],
                        ],
                      );
                    },
                  ),
                ),
                Gap(MediaQuery.of(context).viewPadding.bottom + 20.h),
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
          onPressed: () {
            context.pushNamed(Routes.withdrawScreen.name);
          },
          text: AppString.withdraw,
          fontSize: isTablet ? 30.sp : 16.sp, height: isTablet ? 70 : 60,
        ),
      ),
    );
  }
}
