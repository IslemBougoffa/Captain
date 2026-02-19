import 'package:Captain/core/constants/app_imports.dart';

class CompleteRideDetailScreen extends StatefulWidget {
  const CompleteRideDetailScreen({super.key});

  @override
  State<CompleteRideDetailScreen> createState() => _CompleteRideDetailScreenState();
}

class _CompleteRideDetailScreenState extends State<CompleteRideDetailScreen> {
  GoogleMapController? mapController;
  final LatLng pickupLatLng = const LatLng(21.2424, 72.9919);
  final LatLng dropLatLng = const LatLng(21.1702, 72.8311);
  HomeProvider? providerW;
  Set<Marker> markers = {};
  Set<Polyline> polylines = {};

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      Provider.of<HomeProvider>(context, listen: false).getMapStyle();
    },);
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
    providerW = context.watch<HomeProvider>();
    return Scaffold(
      appBar: CustomAppBar(title: AppString.completeRide),
      body: Padding(
        padding: EdgeInsets.all(20.r),
        child: Column(
          children: [
            Expanded(
              child: Column(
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
                                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                              color: AppTheme.whiteColor,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                        ),
                                        Text(
                                          '₹220',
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
                                          '4.9',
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
                        Gap(15.h),
                        Divider(color: AppTheme.greyLightHoverColor),
                        Gap(15.h),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                AppString.date,
                                style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppTheme.greyLightHoverColor),
                                maxLines: 1,
                              ),
                            ),
                            Expanded(
                              child: Text(
                                '16 July, 2025 / 04:15 PM',
                                style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 18.sp, color: AppTheme.whiteColor),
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
                              style: providerW?.mapStyle,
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
                ],
              ),
            ),
            CustomButton(
              onPressed: () {},
              text: AppString.downloadInvoice,
            ),
          ],
        ),
      ),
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
