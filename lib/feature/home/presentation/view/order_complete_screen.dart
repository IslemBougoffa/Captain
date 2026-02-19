import 'package:Captain/core/common/widgets/custom_styled_rich_text.dart';
import 'package:Captain/core/constants/app_imports.dart';

class OrderCompleteScreen extends StatefulWidget {
  const OrderCompleteScreen({super.key});

  @override
  State<OrderCompleteScreen> createState() => _OrderCompleteScreenState();
}

class _OrderCompleteScreenState extends State<OrderCompleteScreen> {
  final reviewController = TextEditingController();
  final reviewFocus = FocusNode();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return GestureDetector(
      onTap: () {
        reviewFocus.unfocus();
      },
      child: Scaffold(
        appBar: CustomAppBar(title: AppString.orderComplete),
        body: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.topCenter,
                  children: [
                    Padding(
                      padding: EdgeInsets.fromLTRB(20.w, 50.h, 20.w, 20.h),
                      child: Container(
                        padding: EdgeInsets.only(top: 90.h, bottom: 20.h, left: 20.w, right: 20.w),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.r),
                          color: AppTheme.greyLightColor,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            CustomStyledRichText(
                              text: AppString.rateYourCustomer,
                              highlightedWords: ['Customer'],
                              textAlign: TextAlign.start,
                              defaultColor: AppTheme.primaryColor,
                            ),
                            Gap(50.h),
                            Text(
                              AppString.helpCaptainRatingTrip,
                              style: theme.titleMedium?.copyWith(fontSize: 18.sp, color: AppTheme.greyDarkColor),
                            ),
                            Gap(20.h),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                AppString.review,
                                style: theme.titleMedium?.copyWith(fontSize: 18.sp, color: AppTheme.whiteColor),
                              ),
                            ),
                            Gap(10.h),
                            CustomTextFormField(
                              controller: reviewController,
                              focusNode: reviewFocus,
                              hintText: AppString.writeYourReview,
                              maxLines: 4,
                              textAlign: TextAlign.start,
                              filled: true,
                              fillColor: AppTheme.greyDarkColor,
                              borderRadiusAll: BorderRadius.circular(10.r),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10.r),
                                borderSide: BorderSide.none,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10.r),
                                borderSide: BorderSide.none,
                              ),
                              hintStyle: theme.bodyMedium?.copyWith(color: AppTheme.greyLightHoverColor),
                            ),
                            Gap(25.h),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: List.generate(5, (index) {
                                return Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                                  child: SvgPicture.asset(
                                    AppAssets.star,
                                    height: 35.h,
                                  ),
                                );
                              }),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      top: -2.h,
                      child: Container(
                        height: 120.h,
                        width: 120.h,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: AppTheme.backgroundColor, width: 2),
                          image: DecorationImage(
                            image: NetworkImage('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTFvDoY9f33tMM-TI3-8615aaivmuBWat6qMg&s'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Gap(10.h),
            Padding(
              padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 20.h),
              child: CustomButton(
                onPressed: () {
                  context.pushNamed(Routes.rideDetailScreen.name);
                },
                text: AppString.done,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
