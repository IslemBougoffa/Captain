import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/material.dart';
class PermissionService {
  PermissionService._internal();

  factory PermissionService() {
    return PermissionService._internal();
  }

  Future<bool> ensureLocationPermissionAndService() async {
    // 1️⃣ Check and request location permission
    final permissionStatus = await Permission.location.request();

    if (permissionStatus.isGranted) {
      debugPrint('✅ Location permission granted');

      // 2️⃣ Check if location service (GPS) is enabled
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        debugPrint('⚠️ Location services disabled — requesting to enable...');
        await Geolocator.openLocationSettings();

        // Recheck after user returns
        serviceEnabled = await Geolocator.isLocationServiceEnabled();
        if (!serviceEnabled) {
          debugPrint('🚫 User did not enable location services');
          return false;
        }
      }

      debugPrint('📍 Location services enabled');
      return true;
    } else if (permissionStatus.isDenied) {
      debugPrint('⚠️ Location permission denied temporarily');
      // You can show a snackbar or dialog to inform the user
      return false;
    } else if (permissionStatus.isPermanentlyDenied) {
      debugPrint('🚫 Location permission permanently denied');
      await openAppSettings();
      return false;
    } else {
      debugPrint('ℹ️ Location permission status: $permissionStatus');
      return false;
    }
  }
}
