import 'package:Captain/core/common/widgets/custom_container_clipper.dart';
import 'package:Captain/core/common/widgets/dotted_divider.dart';
import 'package:Captain/core/constants/app_imports.dart';

class CouponCard extends StatelessWidget {
  final String discount;
  final String title;
  final String validTill;
  final String vehicleType;
  final String applicableFor;
  final bool isActive;
  final ValueChanged<bool> onToggle;

  const CouponCard({
    super.key,
    required this.discount,
    required this.title,
    required this.validTill,
    required this.vehicleType,
    required this.applicableFor,
    required this.isActive,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final double couponCornerRadius = 10.r;
    final double couponHoleRadius = 20.r;
    final double calculatedCutoutY = 40.h + 72.h + 20.h;
    return ClipPath(
      clipper: TicketClipper(
        holeRadius: couponHoleRadius,
        cornerRadius: couponCornerRadius,
        cutoutY: calculatedCutoutY,
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.r),
          color: AppTheme.greyLightColor,
        ),
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    discount,
                    style: theme.headlineSmall?.copyWith(color: AppTheme.whiteColor, fontWeight: FontWeight.w500),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    context.pushNamed(Routes.editOfferScreen.name);
                  },
                  child: Container(
                    padding: EdgeInsets.all(8.r),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6.r),
                      color: AppTheme.greyDarkColor,
                    ),
                    child: SvgPicture.asset(
                      AppAssets.editIcon,
                      colorFilter: ColorFilter.mode(AppTheme.whiteColor, BlendMode.srcIn),
                    ),
                  ),
                ),
                Gap(10.w),
                GestureDetector(
                  onTap: () {},
                  child: Container(
                    padding: EdgeInsets.all(8.r),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6.r),
                      color: AppTheme.pinkColor,
                    ),
                    child: SvgPicture.asset(AppAssets.deleteIcon),
                  ),
                ),
              ],
            ),
            Gap(2.h),
            Text(
              title,
              style: theme.bodyMedium?.copyWith(color: AppTheme.greyLightHoverColor),
            ),
            Gap(8.h),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Valid: $validTill',
                    style: theme.bodyMedium?.copyWith(color: AppTheme.whiteColor),
                  ),
                ),
                SvgPicture.asset(AppAssets.clockIcon),
                Gap(6.w),
                Text(
                  vehicleType,
                  style: theme.bodyMedium?.copyWith(color: AppTheme.whiteColor),
                ),
                Gap(10.w),
                SvgPicture.asset(AppAssets.multiplePersonIcon),
                Gap(6.w),
                Text(
                  applicableFor,
                  style: theme.bodyMedium?.copyWith(color: AppTheme.whiteColor),
                ),
              ],
            ),
            Gap(25.h),
            DottedDivider(),
            Gap(30.h),
            Container(
              height: 50.h,
              padding: EdgeInsets.all(10.r),
              decoration: BoxDecoration(
                color: AppTheme.greyDarkColor,
                borderRadius: BorderRadius.circular(6.r),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      AppString.activeStatus,
                      style: theme.bodyMedium?.copyWith(color: AppTheme.greyLightHoverColor),
                    ),
                  ),
                  SizedBox(
                    height: 20.h,
                    child: Transform.scale(
                      scale: 0.8,
                      child: Switch(
                        padding: EdgeInsets.zero,
                        value: isActive,
                        onChanged: onToggle,
                        activeThumbColor: AppTheme.whiteColor,
                        activeTrackColor: AppTheme.greenColor,
                        inactiveThumbColor: AppTheme.whiteColor,
                        inactiveTrackColor: AppTheme.greyDarkColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
