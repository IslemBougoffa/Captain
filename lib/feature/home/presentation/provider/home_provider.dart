import 'dart:async';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:Captain/core/common/widgets/custom_snack_bar.dart';
import 'package:Captain/core/constants/app_assets.dart';
import 'package:Captain/core/constants/app_constants.dart';
import 'package:Captain/core/constants/app_string.dart';
import 'package:Captain/core/routes/routes.dart';
import 'package:Captain/core/theme/app_theme.dart';
import 'package:Captain/feature/home/data/model/notification_model.dart';
import 'package:Captain/feature/home/domain/usecase/get_current_position_usecase.dart';
import 'package:Captain/feature/home/domain/usecase/get_multiple_route_usecase.dart';
import 'package:Captain/feature/ride/data/model/ride_model.dart';

class HomeProvider extends ChangeNotifier {
  final GetCurrentLocationUseCase getCurrentLocationUsecase;
  final GetMultipleRouteUsecase getMultipleRouteUsecase;

  HomeProvider({required this.getCurrentLocationUsecase, required this.getMultipleRouteUsecase});

  bool isOnDuty = false;
  bool isOtpVerified = false;

  void verifyOtp() {
    isOtpVerified = true;
    notifyListeners();
  }

  void toggleDuty(bool value) {
    isOnDuty = value;
    notifyListeners();
  }

  final List<RideModel> incomingBookingList = [
    RideModel(
      id: '1',
      driverName: 'Preet Rampersaud',
      driverImage: AppAssets.dummyImage2,
      rating: 4.9,
      pickupLocation: '89, Kiran Apartments, YadunandanPur Trichy - 432162',
      dropLocation: 'Navjivan Restaurant, Bhurakhiya Arcade Surat - Kamrej Hwy, Kavita Society, Nana Varachha, Surat',
      pickupDistance: 0.3,
      dropDistance: 3.6,
      fare: 220,
      progress: 0.60,
    ),
    RideModel(
      id: '2',
      driverName: 'Rajesh Nair',
      driverImage: AppAssets.dummyImage2,
      rating: 4.7,
      pickupLocation: 'Sector 12, Noida - 201301',
      dropLocation: 'Connaught Place, Delhi',
      pickupDistance: 1.2,
      dropDistance: 5.0,
      fare: 180,
      progress: 0.45,
    ),
    RideModel(
      id: '3',
      driverName: 'Kiran Kumar',
      driverImage: AppAssets.dummyImage2,
      rating: 5.0,
      pickupLocation: 'MG Road, Bengaluru',
      dropLocation: 'Electronic City, Bengaluru',
      pickupDistance: 2.3,
      dropDistance: 7.5,
      fare: 350,
      progress: 0.75,
    ),
  ];

  /// Notification
  final List<NotificationModel> mockNotifications = [
    NotificationModel(
      title: 'Order Complete',
      description: 'Your Order May20221210025 Has Been Completed',
      timestamp: DateTime.now().subtract(const Duration(minutes: 20)),
    ),
    NotificationModel(
      title: 'Order Complete',
      description: 'Your Order May20221210025 Has Been Completed',
      timestamp: DateTime.now().subtract(const Duration(hours: 3)),
    ),
    NotificationModel(
      title: 'Order Complete',
      description: 'Your Order May20221210025 Has Been Completed',
      timestamp: DateTime.now().subtract(const Duration(hours: 5)),
    ),
    NotificationModel(
      title: 'Order Complete',
      description: 'Your Order May20221210025 Has Been Completed',
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
    ),
    NotificationModel(
      title: 'Order Complete',
      description: 'Your Order May20221210025 Has Been Completed',
      timestamp: DateTime.now().subtract(const Duration(days: 2)),
    ),
  ];

  /// Book Ride
  CameraPosition? cameraPosition;
  Set<Marker> markers = {};
  final Completer<GoogleMapController> controller = Completer();

  void addMarker({required LatLng location}) async {
    markers.add(
      Marker(
        markerId: MarkerId('favorite_place_${markers.length}'),
        position: location,
        infoWindow: InfoWindow(title: 'Selected Location'),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
      ),
    );
    notifyListeners();
  }

  /// load map style
  String? mapStyle;

  Future<void> getMapStyle() async {
    try {
      final mapJson = await rootBundle.loadString(AppAssets.googleMapJson);
      mapStyle = mapJson;

      log("message mapJson $mapStyle");
      notifyListeners();
    } catch (e) {
      log("error while loading map style $e");
    }
  }

  ///pick up location
  Set<Polyline> polylines = {};
  String? currentAddress;
  LatLng? pickupLatLng;
  LatLng? destinationLatLng;
  GoogleMapController? _mapController;
  bool isFetchingLocation = false;

  /// 📡 Current Location
  Future<void> getCurrentLocation() async {
    isFetchingLocation = true;
    notifyListeners();
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) return;

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.deniedForever) return;

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(accuracy: LocationAccuracy.high, distanceFilter: 0),
      );

      await getCurrentAddress(position: position);
    } catch (e) {
      debugPrint("Location fetch error: $e");
    } finally {
      isFetchingLocation = false;
      notifyListeners();
    }
  }

  /// Get current address from coordinates
  Future<void> getCurrentAddress({required Position position}) async {
    try {
      final response = await getCurrentLocationUsecase.call(
        params: GetCurrentLocationParams(positioned: position, googleKey: AppConstants.googleApiKey),
      );

      response.fold(
        (failure) {
          final context = rootNavigatorKey.currentContext;
          if (context != null) {
            CommonSnackBar.failSnackBar(message: failure.failureMessage ?? AppString.somethingWentWrong, context: context);
          }
        },
        (response) async {
          currentAddress = response.data['results'][0]['formatted_address'];
          notifyListeners();
        },
      );
    } catch (e) {
      CommonSnackBar.failSnackBar(message: AppString.somethingWentWrong, context: rootNavigatorKey.currentContext!);
    }
  }

  /// Convert address → LatLng
  Future<LatLng?> getLatLngFromAddress(String address) async {
    try {
      List<Location> locations = await locationFromAddress(address);
      if (locations.isNotEmpty) {
        return LatLng(locations.first.latitude, locations.first.longitude);
      }
    } catch (e) {
      debugPrint('Geocoding error: $e');
    }
    return null;
  }

  /// 🚦 Initialize Markers & Fetch Multiple Routes
  Future<void> initMarkers({required String pickup, required String destination}) async {
    try {
      if (controller.isCompleted) {
        _mapController = null;
      }

      pickupLatLng = await getLatLngFromAddress(pickup);
      destinationLatLng = await getLatLngFromAddress(destination);

      if (pickupLatLng == null || destinationLatLng == null) return;

      markers.clear();
      markers.addAll([
        Marker(
          markerId: const MarkerId('pickup'),
          position: pickupLatLng!,
          infoWindow: const InfoWindow(title: 'Pickup'),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
        ),
        Marker(
          markerId: const MarkerId('destination'),
          position: destinationLatLng!,
          infoWindow: const InfoWindow(title: 'Destination'),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
        ),
      ]);

      await _getMultipleRoutes();

      cameraPosition = CameraPosition(
        target: LatLng(pickupLatLng!.latitude, pickupLatLng!.longitude),
        zoom: 14, // Slightly more zoomed in for better view
      );

      if (_mapController != null) {
        await _mapController!.animateCamera(CameraUpdate.newCameraPosition(cameraPosition!));
      }

      notifyListeners();
    } catch (e) {
      debugPrint('Error initializing markers: $e');
      // Re-throw to allow error handling in the UI
      rethrow;
    }
  }

  /// 🚗 Fetch Multiple Routes (like Google Maps)
  Future<void> _getMultipleRoutes() async {
    try {
      final response = await getMultipleRouteUsecase.call(
        params: GetMultipleRouteParams(pickUpPosition: pickupLatLng!, destinationPosition: destinationLatLng!, googleKey: AppConstants.googleApiKey),
      );

      response.fold(
        (failure) {
          final context = rootNavigatorKey.currentContext;
          if (context != null) {
            CommonSnackBar.failSnackBar(message: failure.failureMessage ?? AppString.somethingWentWrong, context: context);
          }
        },
        (response) async {
          polylines.clear();

          final routes = response.data['routes'];
          int colorIndex = 0;

          for (var route in routes) {
            final points = route['overview_polyline']['points'];
            final polylineCoordinates = _decodePolyline(points);

            // Different color for each route
            final colors = [AppTheme.primaryColor, AppTheme.greenColor, AppTheme.orangeColor, AppTheme.pinkColor, AppTheme.redColor];

            polylines.add(
              Polyline(
                polylineId: PolylineId('route_$colorIndex'),
                color: colors[colorIndex % colors.length],
                width: colorIndex == 0 ? 6 : 4,
                points: polylineCoordinates,
                patterns: colorIndex == 0 ? [] : [PatternItem.dash(30), PatternItem.gap(5)],
              ),
            );

            colorIndex++;
          }
          notifyListeners();
        },
      );
    } catch (e) {
      CommonSnackBar.failSnackBar(message: AppString.somethingWentWrong, context: rootNavigatorKey.currentContext!);
    }
  }

  /// Decode Google Encoded Polyline
  List<LatLng> _decodePolyline(String encoded) {
    List<LatLng> polylineCoordinates = [];
    int index = 0, len = encoded.length;
    int lat = 0, lng = 0;

    while (index < len) {
      int b, shift = 0, result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1F) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlat = (result & 1) != 0 ? ~(result >> 1) : (result >> 1);
      lat += dlat;

      shift = 0;
      result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1F) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlng = (result & 1) != 0 ? ~(result >> 1) : (result >> 1);
      lng += dlng;

      polylineCoordinates.add(LatLng(lat / 1E5, lng / 1E5));
    }
    return polylineCoordinates;
  }
}
