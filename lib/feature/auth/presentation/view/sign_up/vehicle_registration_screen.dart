import 'package:intl/intl.dart';
import 'package:Captain/core/constants/app_imports.dart';
import 'package:Captain/feature/auth/presentation/view/sign_up/widget/vehicle_registration_widget/vehicle_card_widget.dart';

class VehicleRegistrationScreen extends StatefulWidget {
  final bool isFromProfile;

  const VehicleRegistrationScreen({super.key, required this.isFromProfile});

  @override
  State<VehicleRegistrationScreen> createState() => _VehicleRegistrationScreenState();
}

class _VehicleRegistrationScreenState extends State<VehicleRegistrationScreen>  {
  final vehicleController = TextEditingController();
  final registrationDateController = TextEditingController();
  final vehicleTypeController = TextEditingController();
  final vehicleColorController = TextEditingController();
  final seatController = TextEditingController();
  final vehicleFocusNode = FocusNode();
  final registrationDateFocusNode = FocusNode();
  final vehicleTypeFocusNode = FocusNode();
  final vehicleColorFocusNode = FocusNode();
  final seatFocusNode = FocusNode();
  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    if (widget.isFromProfile) {
      vehicleController.text = "Swift";
      registrationDateController.text = "24-5-2006";
      vehicleTypeController.text = "Four Wheeler";
      vehicleColorController.text = "White";
      seatController.text = "4";
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final provider = Provider.of<AuthenticationProvider>(context, listen: true);

    return GestureDetector(
      onTap: () {
        vehicleFocusNode.unfocus();
        vehicleColorFocusNode.unfocus();
        vehicleTypeFocusNode.unfocus();
        seatFocusNode.unfocus();
        registrationDateFocusNode.unfocus();
      },
      child: Scaffold(
        appBar: CustomAppBar(title: widget.isFromProfile ? AppString.vehicleRegistration : ''),
        body: ResponsiveBuilder(
          builder: (context, sizingInformation) {
            final isLargeScreen = sizingInformation.isTablet || sizingInformation.isDesktop;

            final horizontalPadding = isLargeScreen ? 0.0 : 20.w;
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
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if(!widget.isFromProfile) ...[
                              Padding(
                                padding: EdgeInsets.only(left: horizontalPadding, right: horizontalPadding),
                                child: Text(
                                  AppString.vehicleRegistration,
                                  style: Theme.of(context).textTheme.displayMedium?.copyWith(
                                    fontSize: isLargeScreen ? 42.sp : 28.sp,
                                    color: AppTheme.whiteColor,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              Gap(sizingInformation.isDesktop ? 20.h : 10.h),
                              Padding(
                                padding: EdgeInsets.only(left: horizontalPadding, right: horizontalPadding),
                                child: Text(
                                  AppString.documentVerificationDesc,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontSize: isLargeScreen ? 28.sp : 18.sp,
                                    color: AppTheme.greyLightHoverColor,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              Gap(20.h),
                            ],
                            SizedBox(
                              height: 164.h,
                              child: ListView.separated(
                                scrollDirection: Axis.horizontal,
                                padding: EdgeInsets.only(left: horizontalPadding, right: horizontalPadding),
                                itemCount: provider.suggestionsList.length,
                                separatorBuilder: (context, index) => Gap(15.w),
                                itemBuilder: (context, index) {
                                  final suggestion = provider.suggestionsList[index];
                                  return GestureDetector(
                                    onTap: () {
                                      provider.selectVehicleType(index: index);
                                    },
                                    child: VehicleCardWidget(name: suggestion.name, isSelected: provider.selectedVehicleType == index),
                                  );
                                },
                              ),
                            ),
                            Gap(20.h),

                            Padding(
                              padding: EdgeInsets.only(left: horizontalPadding, right: horizontalPadding),
                              child: Form(
                                key: formKey,

                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      AppString.vehicleName,
                                      style: textTheme.titleLarge?.copyWith(
                                        fontSize: isLargeScreen ? 28.sp : 18.sp,
                                        color: AppTheme.whiteColor,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    Gap(isLargeScreen ? 20.h : 10.h),
                                    CustomTextFormField(

                                      controller: vehicleController,
                                      hintText: AppString.vehicleName,
                                      prefixSvgAsset: AppAssets.vehicleIcon,
                                      prefixActiveColor: AppTheme.whiteColor,
                                      focusNode: vehicleFocusNode,
                                    ),
                                    Gap(20.h),
                                    Text(
                                      AppString.vehicleRegistrationDate,
                                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                        fontSize: isLargeScreen ? 28.sp : 18.sp,
                                        color: AppTheme.whiteColor,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    Gap(10.h),
                                    CustomTextFormField(
                                      onTap: () async {
                                        final date = await showDatePicker(
                                          context: context,
                                          firstDate: DateTime(1900),
                                          lastDate: DateTime(2100),
                                          initialDate: DateTime.now(),
                                          builder: (context, child) {
                                            return Theme(
                                              data: Theme.of(context).copyWith(
                                                colorScheme: Theme.of(context).colorScheme.copyWith(
                                                  primary: AppTheme.primaryColor.withValues(alpha: 0.12),
                                                  onPrimary: AppTheme.primaryColor,
                                                  onSurface: Colors.white,

                                                ),
                                              ),
                                              child: child!,
                                            );
                                          },
                                        );

                                        if (date != null) {
                                          registrationDateController.text = DateFormat("dd/MM/yyyy").format(date);
                                        }
                                      },
                                      readOnly: true,
                                      controller: registrationDateController,
                                      hintText: AppString.vehicleRegistrationDate,
                                      prefixSvgAsset: AppAssets.calenderIcon,
                                      prefixActiveColor: AppTheme.whiteColor,
                                      focusNode: registrationDateFocusNode,
                                    ),
                                    Gap(20.h),

                                    Text(
                                      AppString.selectVehicleType,
                                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                        fontSize: isLargeScreen ? 28.sp : 18.sp,
                                        color: AppTheme.whiteColor,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    Gap(10.h),
                                    CustomTextFormField(

                                      controller: vehicleTypeController,
                                      hintText: AppString.selectVehicleType,
                                      prefixSvgAsset: AppAssets.vehicleIcon,
                                      prefixActiveColor: AppTheme.whiteColor,
                                      focusNode: vehicleTypeFocusNode,
                                    ),
                                    Gap(20.h),

                                    Text(
                                      AppString.vehicleColor,
                                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                        fontSize: isLargeScreen ? 28.sp : 18.sp,
                                        color: AppTheme.whiteColor,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    Gap(10.h),
                                    CustomTextFormField(

                                      controller: vehicleColorController,
                                      hintText: AppString.vehicleColor,
                                      prefixSvgAsset: AppAssets.paintIcon,
                                      prefixActiveColor: AppTheme.whiteColor,
                                      focusNode: vehicleColorFocusNode,
                                    ),
                                    Gap(20.h),

                                    Text(
                                      AppString.seat,
                                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                        fontSize: isLargeScreen ? 28.sp : 18.sp,
                                        color: AppTheme.whiteColor,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    Gap(10.h),
                                    CustomTextFormField(

                                      keyboardType: TextInputType.number,
                                      controller: seatController,
                                      hintText: AppString.maximumSeat,
                                      prefixSvgAsset: AppAssets.seatIcon,
                                      prefixActiveColor: AppTheme.whiteColor,
                                      focusNode: seatFocusNode,
                                    ),
                                    Gap(20.h),

                                    Container(
                                      width: MediaQuery.of(context).size.width,
                                      padding: EdgeInsets.all(isLargeScreen ? 25.r : 20.r),
                                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.r), color: AppTheme.greyLightColor),
                                      child: ListView.separated(
                                        separatorBuilder: (context, index) {
                                          return Padding(
                                            padding: EdgeInsets.symmetric(vertical: 20.h),
                                            child: Divider(color: AppTheme.greyDarkColor, height: 1),
                                          );
                                        },
                                        padding: EdgeInsets.zero,
                                        itemCount: provider.reasons.length,
                                        physics: NeverScrollableScrollPhysics(),
                                        shrinkWrap: true,
                                        itemBuilder: (context, index) {
                                          final reason = provider.reasons[index];
                                          return InkWell(
                                            onTap: () {
                                              provider.selectReasons(index);
                                            },
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              crossAxisAlignment: CrossAxisAlignment.center,
                                              children: [
                                                Expanded(
                                                  child: Text(
                                                    reason,
                                                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                                      fontSize: isLargeScreen ? 28.sp : 18.sp,
                                                      color: provider.selectedReason == index ? AppTheme.whiteColor : AppTheme.greyDarkColor,
                                                      fontWeight: FontWeight.w600,
                                                    ),
                                                  ),
                                                ),
                                                Container(
                                                  height: isLargeScreen ? 30.h : 20.h,
                                                  width: isLargeScreen ? 30.h : 20.h,
                                                  decoration: BoxDecoration(shape: BoxShape.circle, color: AppTheme.yellowLight),
                                                  child: Container(
                                                    margin: EdgeInsets.all(2),
                                                    decoration: BoxDecoration(
                                                      shape: BoxShape.circle,
                                                      color: provider.selectedReason == index ? AppTheme.primaryColor : AppTheme.greyLightColor,
                                                      border: Border.all(color: AppTheme.greyLightColor, width: 1.5),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ),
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
                                // if(formKey.currentState!.validate()) {
                                context.pushNamed(Routes.bankDetailScreen.name, queryParameters: {AppConstants.isFromProfile: 'false'});
                                // }
                              },
                        text: widget.isFromProfile ? AppString.update : AppString.next,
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
    vehicleController.dispose();
    registrationDateController.dispose();
    vehicleTypeController.dispose();
    vehicleColorController.dispose();
    seatController.dispose();

    vehicleFocusNode.dispose();
    registrationDateFocusNode.dispose();
    vehicleColorFocusNode.dispose();
    vehicleTypeFocusNode.dispose();
    seatFocusNode.dispose();
    super.dispose();
  }
}
