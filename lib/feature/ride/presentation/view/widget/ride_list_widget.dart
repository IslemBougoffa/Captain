import 'package:Captain/core/constants/app_imports.dart';
import 'package:Captain/feature/ride/data/model/ride_model.dart';

class RideListWidget extends StatelessWidget {
  final List<RideModel> rideList;
  final bool showProgressAndButtons;
  final VoidCallback? onTap;
  final VoidCallback? onAccept;
  final VoidCallback? onIgnore;

  const RideListWidget({
    super.key,
    required this.rideList,
    this.onTap,
    this.onAccept,
    this.onIgnore,
    this.showProgressAndButtons = false,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      padding: EdgeInsets.all(20.r),
      separatorBuilder: (context, index) => Gap(20.h),
      itemCount: rideList.length,
      itemBuilder: (context, index) {
        final ride = rideList[index];
        return GestureDetector(
          onTap: onTap,
          child: Container(
            padding: EdgeInsets.all(12.r),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.r),
              color: AppTheme.greyLightColor,
            ),
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.all(12.r),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10.r),
                    color: AppTheme.greyDarkColor,
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8.r),
                        child: SizedBox(
                          width: 60.h,
                          height: 60.h,
                          child: Image.asset(
                            AppAssets.dummyImage2,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Gap(10.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    ride.driverName,
                                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      color: AppTheme.whiteColor,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                                Text(
                                  '₹${ride.fare}',
                                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    color: AppTheme.greenColor,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              spacing: 6.w,
                              children: [
                                SvgPicture.asset(AppAssets.star),
                                Text(
                                  '${ride.rating}',
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppTheme.greyLightHoverColor),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Gap(20.h),
                PickupDestinationRowWidget(
                  pickupText: ride.pickupLocation,
                  destinationText: ride.dropLocation,
                ),
                Gap(20.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      AppString.pickUp,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppTheme.greyLightHoverColor),
                    ),
                    Text(
                      '${ride.pickupDistance} Km',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 18.sp, color: AppTheme.whiteColor),
                    ),
                  ],
                ),
                Gap(8.h),
                Divider(color: AppTheme.greyLightHoverColor),
                Gap(8.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      AppString.drop,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppTheme.greyLightHoverColor),
                    ),
                    Text(
                      '${ride.dropDistance} Km',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 18.sp, color: AppTheme.whiteColor),
                    ),
                  ],
                ),
                if(showProgressAndButtons) ...[
                  Gap(20.h),
                  Container(
                    height: 20,
                    width: MediaQuery.sizeOf(context).width,
                    padding: EdgeInsets.all(3.r),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20.r),
                      color: AppTheme.greyDarkColor,
                      border: Border.all(color: AppTheme.primaryColor),
                    ),
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        return Stack(
                          children: [
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 500),
                              width: constraints.maxWidth * ride.progress,
                              decoration: BoxDecoration(
                                color: AppTheme.primaryColor,
                                borderRadius: BorderRadius.circular(20.r),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                  Gap(12.h),
                  Row(
                    spacing: 10.w,
                    children: [
                      Expanded(
                        child: CustomButton(
                          onPressed: onIgnore ?? () {},
                          text: AppString.ignore,
                          borderSide: BorderSide(color: AppTheme.whiteColor),
                          variant: ButtonVariant.outlined,
                          textColor: AppTheme.whiteColor,
                        ),
                      ),
                      Expanded(
                        child: CustomButton(
                          onPressed: onAccept ?? () {},
                          text: AppString.accept,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
