import 'package:Captain/core/constants/app_imports.dart';
import 'package:Captain/feature/offers/presentation/provider/offers_provider.dart';

class EditOfferScreen extends StatefulWidget {
  const EditOfferScreen({super.key});

  @override
  State<EditOfferScreen> createState() => _EditOfferScreenState();
}

class _EditOfferScreenState extends State<EditOfferScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return Consumer<OffersProvider>(
      builder: (context, provider, _) {
        return GestureDetector(
          onTap: () {
            provider.unfocusAll();
          },
          child: Scaffold(
            appBar: CustomAppBar(title: AppString.editOffer),
            body: ResponsiveBuilder(
              builder: (context, sizingInformation) {
                final isLargeScreen = sizingInformation.isTablet || sizingInformation.isDesktop;
                final horizontalPadding = isLargeScreen ? MediaQuery.of(context).size.width * 0.15 : 20.w;
                final maxWidth = sizingInformation.isDesktop ? 900.w : 600.w;

                return Padding(
                  padding: EdgeInsets.fromLTRB(horizontalPadding, 10.h, horizontalPadding, 0),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: maxWidth),
                    child: Column(
                      children: [
                        Expanded(
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                buildLabel(isLargeScreen, title: AppString.vehicleType),
                                Gap(isLargeScreen ? 20.h : 10.h),
                                CustomTextFormField(
                                  controller: provider.vehicleTypeController,
                                  hintText: AppString.enterVehicleType,
                                  focusNode: provider.vehicleTypeFocus,
                                  prefixSvgAsset: AppAssets.carIcon,
                                  textInputAction: TextInputAction.next,
                                ),
                                Gap(20.h),
                                buildLabel(isLargeScreen, title: AppString.offerDiscount),
                                Gap(isLargeScreen ? 20.h : 10.h),
                                CustomTextFormField(
                                  controller: provider.discountController,
                                  hintText: AppString.enterDiscount,
                                  focusNode: provider.discountFocus,
                                  prefixSvgAsset: AppAssets.promosUnFillIcon,
                                  textInputAction: TextInputAction.next,
                                  keyboardType: TextInputType.number,
                                ),
                                Gap(20.h),
                                buildLabel(isLargeScreen, title: AppString.startDate),
                                Gap(isLargeScreen ? 20.h : 10.h),
                                CustomTextFormField(
                                  readOnly: true,
                                  controller: provider.startDateController,
                                  hintText: AppString.selectDate,
                                  focusNode: provider.startDateFocus,
                                  prefixSvgAsset: AppAssets.calenderIcon,
                                  prefixActiveColor: AppTheme.whiteColor,
                                  onTap: () {
                                    selectDate(provider.startDateController, provider, isStartDate: true);
                                  },
                                ),
                                Gap(20.h),
                                buildLabel(isLargeScreen, title: AppString.endDate),
                                Gap(isLargeScreen ? 20.h : 10.h),
                                CustomTextFormField(
                                  readOnly: true,
                                  controller: provider.endDateController,
                                  hintText: AppString.selectDate,
                                  focusNode: provider.endDateFocus,
                                  prefixSvgAsset: AppAssets.calenderIcon,
                                  prefixActiveColor: AppTheme.whiteColor,
                                  onTap: () {
                                    selectDate(provider.endDateController, provider, isStartDate: false);
                                  },
                                ),
                                Gap(20.h),
                                buildLabel(isLargeScreen, title: AppString.availableSeat),
                                Gap(isLargeScreen ? 20.h : 10.h),
                                CustomTextFormField(
                                  controller: provider.seatController,
                                  hintText: AppString.enterAvailableSeat,
                                  focusNode: provider.seatFocus,
                                  prefixSvgAsset: AppAssets.seatIcon,
                                  textInputAction: TextInputAction.next,
                                ),
                                Gap(20.h),
                                buildLabel(isLargeScreen, title: AppString.kilometers),
                                Gap(isLargeScreen ? 20.h : 10.h),
                                CustomTextFormField(
                                  controller: provider.kilometerController,
                                  hintText: AppString.enterKilometer,
                                  focusNode: provider.kilometerFocus,
                                  prefixSvgAsset: AppAssets.kilometerIcon,
                                ),
                                Gap(20.h),
                                Container(
                                  padding: EdgeInsets.all(12.r),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10.r),
                                    color: AppTheme.greyLightColor,
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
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
                                                value: provider.activeStatus,
                                                onChanged: (value) {
                                                  provider.toggleSwitch(value);
                                                },
                                                activeThumbColor: AppTheme.whiteColor,
                                                activeTrackColor: AppTheme.greenColor,
                                                inactiveThumbColor: AppTheme.whiteColor,
                                                inactiveTrackColor: AppTheme.greyDarkColor,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Gap(6.h),
                                      Text(
                                        AppString.deactivateActivateStatus,
                                        style: theme.bodySmall?.copyWith(color: AppTheme.greyLightHoverColor, fontWeight: FontWeight.w300),
                                      ),
                                    ],
                                  ),
                                ),
                                Gap(20.h),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(bottom: 20.h, top: 10.h),
                          child: CustomButton(
                            onPressed: () {},
                            text: AppString.next,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  Widget buildLabel(bool isLargeScreen, {required String title}) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
        fontSize: isLargeScreen ? 28.sp : 18.sp,
        color: AppTheme.whiteColor,
      ),
    );
  }

  Future<void> selectDate(
      TextEditingController controller, OffersProvider provider, {required bool isStartDate}) async {
    provider.unfocusAll();

    DateTime? selectedStartDate;
    if (provider.startDateController.text.isNotEmpty) {
      final parts = provider.startDateController.text.split('/');
      selectedStartDate = DateTime(
        int.parse(parts[2]),
        int.parse(parts[1]),
        int.parse(parts[0]),
      );
    }

    final pickedDate = await showDatePicker(
      context: context,
      initialDate: isStartDate
          ? (selectedStartDate ?? DateTime.now())
          : (selectedStartDate ?? DateTime.now()),
      firstDate: isStartDate
          ? DateTime(1900)
          : (selectedStartDate ?? DateTime(1900)),
      lastDate: DateTime(2050),
      builder: (context, child) => Theme(
        data: AppTheme.darkTheme.copyWith(
          colorScheme: AppTheme.darkTheme.colorScheme.copyWith(
            primary: AppTheme.primaryColor,
            onPrimary: AppTheme.whiteColor,
            surface: AppTheme.backgroundColor,
            onSurface: AppTheme.whiteColor,
          ),
          textButtonTheme: TextButtonThemeData(
            style: TextButton.styleFrom(foregroundColor: AppTheme.primaryColor),
          ),
        ),
        child: child!,
      ),
    );

    if (pickedDate != null) {
      controller.text =
      "${pickedDate.day.toString().padLeft(2, '0')}/${pickedDate.month.toString().padLeft(2, '0')}/${pickedDate.year}";
    }
  }
}
