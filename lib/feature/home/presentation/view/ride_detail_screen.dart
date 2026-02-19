import 'package:Captain/core/constants/app_imports.dart';
import 'package:share_plus/share_plus.dart';

class RideDetailScreen extends StatefulWidget {
  const RideDetailScreen({super.key});

  @override
  State<RideDetailScreen> createState() => _RideDetailScreenState();
}

class _RideDetailScreenState extends State<RideDetailScreen> {
  GoogleMapController? mapController;
  final LatLng pickupLatLng = const LatLng(21.2412, 72.8808);
  final LatLng dropLatLng = const LatLng(21.2408, 72.8806);
  Set<Marker> markers = {};
  Set<Polyline> polylines = {};

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      Provider.of<HomeProvider>(context, listen: false).getMapStyle();
    });
    markers = {
      Marker(
        markerId: const MarkerId('pickup'),
        position: pickupLatLng,
        infoWindow: const InfoWindow(title: 'Pickup Location'),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
      ),
      Marker(
        markerId: const MarkerId('drop'),
        position: dropLatLng,
        infoWindow: const InfoWindow(title: 'Drop Location'),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
      ),
    };

    polylines = {
      Polyline(
        polylineId: const PolylineId('route'),
        color: AppTheme.primaryColor,
        width: 4,
        points: [pickupLatLng, dropLatLng],
      ),
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: CustomAppBar(
        title: AppString.rideDetail,
        isTrailing: true,
        onTrailingTap: () {
          SharePlus.instance.share(ShareParams(text: 'Test'));
        },
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20.r),
        child: Consumer<HomeProvider>(
          builder: (context, provider, child) {
            return Column(
              children: [
                Container(
                  padding: EdgeInsets.all(12.r),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10.r),
                    color: AppTheme.greyLightColor,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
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
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          'Preet Rampersaud',
                                          style: theme.bodyLarge?.copyWith(
                                            color: AppTheme.whiteColor,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ),
                                      Text(
                                        '₹220',
                                        style: theme.bodyLarge?.copyWith(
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
                                        '4.9',
                                        style: theme.bodyMedium?.copyWith(color: AppTheme.greyLightHoverColor),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Gap(15.h),
                      Divider(color: AppTheme.greyLightHoverColor),
                      Gap(15.h),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              AppString.date,
                              style: theme.bodyLarge?.copyWith(color: AppTheme.greyLightHoverColor),
                              maxLines: 1,
                            ),
                          ),
                          Expanded(
                            child: Text(
                              '16 July, 2025 / 04:15 PM',
                              style: theme.titleMedium?.copyWith(fontSize: 18.sp, color: AppTheme.whiteColor),
                              textAlign: TextAlign.end,
                              maxLines: 1,
                            ),
                          ),
                        ],
                      ),
                      Gap(10.h),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12.r),
                        child: SizedBox(
                          height: 205.h,
                          width: MediaQuery.sizeOf(context).width,
                          child: GoogleMap(
                            onMapCreated: (controller) {
                              mapController = controller;
                              _moveCamera();
                            },
                            initialCameraPosition: CameraPosition(
                              target: pickupLatLng,
                              zoom: 4.5,
                            ),
                            markers: markers,
                            polylines: polylines,
                            zoomControlsEnabled: false,
                            myLocationButtonEnabled: false,
                            compassEnabled: true,
                            scrollGesturesEnabled: true,
                            rotateGesturesEnabled: true,
                            tiltGesturesEnabled: true,
                            zoomGesturesEnabled: true,
                            mapType: MapType.normal,
                            style: provider.mapStyle,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Gap(20.h),
                PickupDestinationRowWidget(
                  pickupText: '89, Kiran Apartments, YadunandanPur Trichy - 432162',
                  destinationText: 'Navjivan Restaurant, Bhurakhiya Arcade Surat - Kamrej Hwy, Sarthana Jakat Naka, Kavita Society, Nana Varachha Surat, Gujarat 395006 India',
                ),
                Gap(20.h),
                Container(
                  padding: EdgeInsets.all(10.r),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10.r),
                    color: AppTheme.greyLightColor,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      fareDetailRow(
                        title: AppString.rideFare,
                        amount: '₹190.00',
                      ),
                      fareDetailRow(
                        title: AppString.totalAccessFee,
                        amount: '₹15.00',
                      ),
                      fareDetailRow(
                        title: AppString.couponSaving,
                        amount: '-05.00',
                        amountColor: AppTheme.redColor,
                        dividerColor: AppTheme.whiteColor,
                      ),
                      fareDetailRow(
                        title: AppString.totalPaid,
                        amount: '₹220.00',
                        amountColor: AppTheme.greenColor,
                        showDivider: false,
                      ),
                    ],
                  ),
                ),
                Gap(20.h),
                Container(
                  padding: EdgeInsets.all(10.r),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10.r),
                    color: AppTheme.greyLightColor,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      fareDetailRow(
                        title: AppString.paymentID,
                        amount: '#0111',
                      ),
                      fareDetailRow(
                        title: AppString.paymentType,
                        amount: 'Cash',
                      ),
                      fareDetailRow(
                        title: AppString.status,
                        amount: 'Paid',
                        showDivider: false,
                      ),
                    ],
                  ),
                ),
                Gap(30.h),
                CustomButton(
                  onPressed: () {
                    context.goNamed(Routes.homeScreen.name);
                  },
                  text: AppString.readyNextOrder,
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget fareDetailRow({
    required String title,
    required String amount,
    Color amountColor = AppTheme.whiteColor,
    bool showDivider = true,
    Color? dividerColor,
  }) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppTheme.greyLightHoverColor,
                ),
              ),
            ),
            Expanded(
              child: Text(
                amount,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: amountColor,
                  fontSize: 18.sp,
                ),
                textAlign: TextAlign.end,
              ),
            ),
          ],
        ),
        if(showDivider) ...[
          Gap(10.h),
          Divider(color: dividerColor ?? AppTheme.greyDarkColor),
          Gap(10.h),
        ],
      ],
    );
  }

  void _moveCamera() async {
    final bounds = LatLngBounds(
      southwest: LatLng(
        pickupLatLng.latitude <= dropLatLng.latitude
            ? pickupLatLng.latitude
            : dropLatLng.latitude,
        pickupLatLng.longitude <= dropLatLng.longitude
            ? pickupLatLng.longitude
            : dropLatLng.longitude,
      ),
      northeast: LatLng(
        pickupLatLng.latitude > dropLatLng.latitude
            ? pickupLatLng.latitude
            : dropLatLng.latitude,
        pickupLatLng.longitude > dropLatLng.longitude
            ? pickupLatLng.longitude
            : dropLatLng.longitude,
      ),
    );

    await mapController?.animateCamera(
      CameraUpdate.newLatLngBounds(bounds, 60),
    );
  }
}
