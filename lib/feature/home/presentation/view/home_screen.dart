import 'package:Captain/core/constants/app_imports.dart';
import 'package:Captain/feature/drawer/drawer-screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final Completer<GoogleMapController> _controller = Completer();
  GoogleMapController? googleMapController;
  CameraPosition? _kGooglePlex;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      await PermissionService().ensureLocationPermissionAndService();
      Provider.of<HomeProvider>(context, listen: false).getMapStyle();

      final geoPosition = await Geolocator.getCurrentPosition(
        locationSettings: Platform.isIOS
            ? AppleSettings(accuracy: LocationAccuracy.high)
            : AndroidSettings(accuracy: LocationAccuracy.high),
      );
      _kGooglePlex = CameraPosition(
        target: LatLng(geoPosition.latitude, geoPosition.longitude),
        zoom: 15,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return ResponsiveBuilder(
      builder: (context, sizingInformation) {
        final isLargeScreen =
            sizingInformation.isTablet || sizingInformation.isDesktop;

        return Scaffold(
          drawer: DrawerScreen(
            selectedIndex: 0, // الصفحة الحالية
            onTapItem: (index) {
              print("Clicked item: $index");

              // مثال Navigation
              if (index == 0) {
                // Home
              } else if (index == 1) {
                // Profile
              }
            },
          ),

          appBar: AppBar(
            leading: Builder(
              builder: (context) => IconButton(
                icon: const Icon(Icons.menu),
                onPressed: () {
                  Scaffold.of(context).openDrawer();
                },
              ),
            ),
          ),
          body: Consumer2<HomeProvider, BottomBarProvider>(
            builder: (context, provider, value, child) {
              return Stack(
                children: [
                  GoogleMap(
                    markers: provider.markers,
                    style: provider.mapStyle,
                    initialCameraPosition:
                        _kGooglePlex ??
                        CameraPosition(target: LatLng(20.5937, 78.9629)),
                    onTap: (argument) {},
                    zoomControlsEnabled: false,
                    myLocationButtonEnabled: false,
                    compassEnabled: true,
                    scrollGesturesEnabled: true,
                    rotateGesturesEnabled: true,
                    tiltGesturesEnabled: true,
                    zoomGesturesEnabled: true,
                    myLocationEnabled: true,
                    onMapCreated: (GoogleMapController controller) {
                      _controller.complete(controller);
                    },
                  ),
                  Align(
                    alignment: AlignmentGeometry.topCenter,
                    child: Container(
                      margin: EdgeInsets.only(
                        top: MediaQuery.viewPaddingOf(context).top + 20,
                        left: 20.w,
                        right: 20.w,
                      ),
                      padding: EdgeInsets.only(
                        top: 5.h,
                        left: 5.w,
                        bottom: 5.h,
                        right: 15.w,
                      ),
                      height: 50.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadiusGeometry.circular(100.r),
                        border: Border.all(color: AppTheme.whiteColor),
                        color: AppTheme.greyLightColor,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: () {
                              value.onItemTapped(3);
                              StatefulNavigationShell.of(context).goBranch(3);
                            },
                            child: Container(
                              height: isLargeScreen ? 80.h : 40.h,
                              width: isLargeScreen ? 80.h : 40.h,
                              alignment: AlignmentGeometry.center,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: AppTheme.whiteColor),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppTheme.backgroundColor,
                                    offset: Offset(1.5, 1.5),
                                  ),
                                ],
                              ),
                              clipBehavior: Clip.antiAlias,
                              child: ClipOval(
                                child: CachedNetworkImage(
                                  imageUrl:
                                      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTFvDoY9f33tMM-TI3-8615aaivmuBWat6qMg&s',
                                  fit: BoxFit.cover,
                                  errorWidget: (context, url, error) {
                                    return Image.asset(AppAssets.dummyImage);
                                  },
                                  placeholder: (context, url) {
                                    return Image.asset(AppAssets.dummyImage);
                                  },
                                ),
                              ),
                            ),
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                provider.isOnDuty
                                    ? AppString.onDuty
                                    : AppString.offDuty,
                                style: theme.bodyMedium?.copyWith(
                                  color: provider.isOnDuty
                                      ? AppTheme.greenColor
                                      : AppTheme.whiteColor,
                                ),
                              ),
                              Gap(10.w),
                              SizedBox(
                                height: 20.h,
                                child: Transform.scale(
                                  scale: 0.8,
                                  child: Switch(
                                    padding: EdgeInsets.zero,
                                    value: provider.isOnDuty,
                                    onChanged: provider.toggleDuty,
                                    activeThumbColor: AppTheme.whiteColor,
                                    activeTrackColor: AppTheme.greenColor,
                                    inactiveThumbColor: AppTheme.whiteColor,
                                    inactiveTrackColor: AppTheme.greyDarkColor,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          GestureDetector(
                            onTap: () {
                              context.pushNamed(Routes.notificationScreen.name);
                            },
                            child: SvgPicture.asset(
                              AppAssets.notificationIcon,
                              height: isLargeScreen ? 34.h : 25.h,
                              width: isLargeScreen ? 34.h : 25.h,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (provider.isOnDuty)
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Container(
                        margin: EdgeInsets.only(
                          left: 20.w,
                          right: 20.w,
                          top: 20.h,
                          bottom:
                              MediaQuery.of(context).viewPadding.bottom +
                              (isLargeScreen ? 200.h : 100.h),
                        ),
                        padding: EdgeInsets.all(20.r),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.r),
                          color: AppTheme.greyLightColor,
                        ),
                        child: Column(
                          children: [
                            GestureDetector(
                              onTap: () {
                                context.pushNamed(
                                  Routes.incomingBookingScreen.name,
                                );
                              },
                              child: Container(
                                padding: EdgeInsets.all(20.r),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10.r),
                                  color: AppTheme.greyDarkColor,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      spacing: 6.h,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '12 ride',
                                          style: theme.titleMedium?.copyWith(
                                            fontSize: 18.sp,
                                            color: AppTheme.whiteColor,
                                          ),
                                        ),
                                        Text(
                                          '₹2951',
                                          style: theme.bodyMedium?.copyWith(
                                            color: AppTheme.greyLightHoverColor,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SvgPicture.asset(
                                      AppAssets.arrowForwardIcon,
                                      height: 25.h,
                                      colorFilter: ColorFilter.mode(
                                        AppTheme.whiteColor,
                                        BlendMode.srcIn,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Gap(20.h),
                            RideLocationDetailsWidget(
                              pickupLocation:
                                  'My Home Mangala Road KMR Estates, Kondapur, Hyderabad, Telangana, India',
                              destinationLocation:
                                  'Pride Honda, Service Road, Silicon Valley, Madhapur, Telangana, India',
                              isLargeScreen: isLargeScreen,
                            ),
                            Gap(20.h),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Column(
                                  children: [
                                    Gap(4.h),
                                    SvgPicture.asset(
                                      AppAssets.rupeeIcon,
                                      colorFilter: ColorFilter.mode(
                                        AppTheme.whiteColor,
                                        BlendMode.srcIn,
                                      ),
                                      height: 24.h,
                                    ),
                                  ],
                                ),
                                Gap(20.w),
                                Expanded(
                                  child: Column(
                                    spacing: 12.h,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '₹1,500',
                                        style: theme.bodyLarge?.copyWith(
                                          color: AppTheme.whiteColor,
                                        ),
                                      ),
                                      Text(
                                        'Your Estimated Earnings',
                                        style: theme.bodySmall?.copyWith(
                                          color: AppTheme.greyLightHoverColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Text(
                                  '+₹150',
                                  style: theme.bodyLarge?.copyWith(
                                    color: AppTheme.greenColor,
                                  ),
                                ),
                              ],
                            ),
                            Gap(20.h),
                            Container(
                              height: 20,
                              width: MediaQuery.sizeOf(context).width,
                              padding: EdgeInsets.all(3.r),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20.r),
                                color: AppTheme.greyDarkColor,
                                border: Border.all(
                                  color: AppTheme.primaryColor,
                                ),
                              ),
                              child: LayoutBuilder(
                                builder: (context, constraints) {
                                  return Stack(
                                    children: [
                                      AnimatedContainer(
                                        duration: const Duration(
                                          milliseconds: 500,
                                        ),
                                        width: constraints.maxWidth * 0.55,
                                        decoration: BoxDecoration(
                                          color: AppTheme.primaryColor,
                                          borderRadius: BorderRadius.circular(
                                            20.r,
                                          ),
                                        ),
                                      ),
                                    ],
                                  );
                                },
                              ),
                            ),
                            Gap(20.h),
                            Row(
                              spacing: 10.w,
                              children: [
                                Expanded(
                                  child: CustomButton(
                                    onPressed: () {},
                                    text: AppString.ignore,
                                    borderSide: BorderSide(
                                      color: AppTheme.whiteColor,
                                    ),
                                    variant: ButtonVariant.outlined,
                                    textColor: AppTheme.whiteColor,
                                  ),
                                ),
                                Expanded(
                                  child: CustomButton(
                                    onPressed: () async {
                                      await provider.getCurrentLocation();
                                      await provider.initMarkers(
                                        pickup: provider.currentAddress ?? "",
                                        destination: 'delhi',
                                      );
                                      context.pushNamed(
                                        Routes.pickUpScreen.name,
                                      );
                                    },
                                    text: AppString.accept,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        );
      },
    );
  }
}