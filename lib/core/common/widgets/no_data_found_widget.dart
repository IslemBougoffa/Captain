import 'package:Captain/core/common/widgets/custom_styled_rich_text.dart';
import 'package:Captain/core/constants/app_imports.dart';

class NoDataFoundWidget extends StatelessWidget {
  const NoDataFoundWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start,children: [
      CustomStyledRichText(text: "No Data Available", highlightedWords: ['Available'], textAlign: TextAlign.start),
      Gap(10.h),
      Text(
        'there is no data to show you tight now.',
        maxLines: 4,
        textAlign: TextAlign.start,
        style: Theme.of(
          context,
        ).textTheme.titleLarge?.copyWith(fontSize:  18.sp, color: AppTheme.greyDashLightColor),
      ),      Gap(20.h),

      ClipRRect(borderRadius:BorderRadius.circular(20.r),child: Image.asset(AppAssets.noDataFound))
    ],);
  }
}
