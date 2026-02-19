
import 'package:Captain/core/constants/app_imports.dart';
import 'package:Captain/core/utils/utils.dart';

class PickUpScreen extends StatefulWidget {
  const PickUpScreen({super.key});

  @override
  State<PickUpScreen> createState() => _PickUpScreenState();
}

class _PickUpScreenState extends State<PickUpScreen> {
  @override
  void initState() {
    super.initState();
    _setUpMap();
  }

  Future<void> _setUpMap() async {
    final homeProvider = Provider.of<HomeProvider>(context, listen: false);
    homeProvider.getMapStyle();

    final position = await Geolocator.getCurrentPosition(
      locationSettings: Platform.isIOS ? AppleSettings(accuracy: LocationAccuracy.high) : AndroidSettings(accuracy: LocationAccuracy.high),
    );
    homeProvider.cameraPosition = CameraPosition(target: LatLng(position.latitude, position.longitude), zoom: 15);

    if (homeProvider.controller.isCompleted) {
      final controller = await homeProvider.controller.future;
      controller.animateCamera(
        CameraUpdate.newLatLngZoom(LatLng(position.latitude, position.longitude), 16),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<HomeProvider>(
        builder: (context, provider, child) {

          return Stack(
            children: [
              GoogleMap(
                markers: provider.markers,
                style: provider.mapStyle,
                polylines: provider.polylines,
                initialCameraPosition: provider.cameraPosition ?? CameraPosition(target: LatLng(20.5937, 78.9629)),
                zoomControlsEnabled: false,
                myLocationButtonEnabled: false,
                compassEnabled: true,
                scrollGesturesEnabled: true,
                rotateGesturesEnabled: true,
                tiltGesturesEnabled: true,
                zoomGesturesEnabled: true,
                myLocationEnabled: true,
                onTap: (argument) {
                  provider.addMarker(location: argument);
                },
                onMapCreated: (GoogleMapController controller) {
                  provider.controller.complete(controller);
                },
              ),
              Align(
                alignment: AlignmentGeometry.topCenter,
                child: CustomAppBar(),
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomButton(
                            onPressed: () {},
                            width: 150.w,
                            child: Row(
                              spacing: 10.w,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SvgPicture.asset(AppAssets.navigateIcon),
                                Text(
                                  AppString.navigate,
                                  style: Theme.of(context).textTheme.bodyLarge,
                                ),
                              ],
                            ),
                          ),
                          if(provider.isOtpVerified)
                            CustomButton(
                              onPressed: () {},
                              text: AppString.sos,
                              width: 76.w,
                              backgroundColor: AppTheme.redColor,
                            ),
                        ],
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(left: 20.w, right: 20.w, top: 20.h,
                        bottom: MediaQuery.of(context).viewPadding.bottom + 20.h,
                      ),
                      padding: EdgeInsets.all(20.r),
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
                                    child:Image.asset(
                                      AppAssets.dummyImage2,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Gap(10.w),
                                Expanded(
                                  child: Text(
                                    'Preet Rampersaud',
                                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      color: AppTheme.whiteColor,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Gap(18.h),
                          Container(
                            padding: EdgeInsets.all(12.r),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8.r),
                              color: AppTheme.greyDarkColor,
                            ),
                            child: Text(
                              'Navjivan Restaurant, Bhurakhiya Arcade Surat - Kamrej Hwy, Sarthana Jakat Naka, Kavita Society, Nana Varachha Surat, Gujarat 395006 India',
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppTheme.whiteColor),
                            ),
                          ),
                          Gap(20.h),
                          Row(
                            spacing: 10.w,
                            children: [
                              Expanded(
                                child: CustomButton(
                                  onPressed: () {
                                    context.pushNamed(Routes.chatWithDriverScreen.name);
                                  },
                                  text: AppString.message,
                                  backgroundColor: AppTheme.greyDarkColor,
                                  textColor: AppTheme.whiteColor,
                                ),
                              ),
                              CustomRRectIconWidget(
                                onTap: () {
                                  makePhoneCall('9876543210');
                                },
                                icon: AppAssets.phoneIcon,
                                backgroundColor: AppTheme.greyDarkColor,
                                iconColor: AppTheme.whiteColor,
                              ),
                            ],
                          ),
                          Gap(10.h),
                          CustomButton(
                            onPressed: () {
                              if (!provider.isOtpVerified) {
                                context.pushNamed(Routes.customerOtpVerification.name);
                              } else {
                                context.pushNamed(Routes.paymentCompleteScreen.name);
                              }
                            },
                            text: provider.isOtpVerified ? AppString.completeRide : AppString.pickUp,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
