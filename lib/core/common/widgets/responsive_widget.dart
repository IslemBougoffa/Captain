import 'dart:developer';
import 'package:flutter/material.dart';

/// Enum representing different device screen types
enum DeviceScreenType { mobile, tablet, desktop }

/// Enum representing different device sizes
enum DeviceSize { small, medium, large }

/// A widget that helps build responsive UI based on different screen sizes
class ResponsiveBuilder extends StatelessWidget {
  /// Function that builds the UI based on the context and sizing information
  final Widget Function(BuildContext context, SizingInformation sizingInformation) builder;

  /// Constructor for the ResponsiveBuilder
  const ResponsiveBuilder({super.key, required this.builder});

  @override
  Widget build(BuildContext context) {
    var mediaQuery = MediaQuery.of(context);

    return LayoutBuilder(
      builder: (context, boxConstraints) {
        log("${mediaQuery.size} ${getDeviceType(mediaQuery)} ${getDeviceSize(mediaQuery)}", name: "ScreenSize");
        var sizingInformation = SizingInformation(
          orientation: mediaQuery.orientation,
          deviceScreenType: getDeviceType(mediaQuery),
          deviceSize: getDeviceSize(mediaQuery),
          screenSize: mediaQuery.size,
          localWidgetSize: Size(boxConstraints.maxWidth, boxConstraints.maxHeight),
        );
        return builder(context, sizingInformation);
      },
    );
  }

  /// Get the device type based on screen width
  DeviceScreenType getDeviceType(MediaQueryData mediaQuery) {
    double deviceWidth = mediaQuery.size.width;

    if (deviceWidth > 950) {
      return DeviceScreenType.desktop;
    }

    if (deviceWidth > 600) {
      return DeviceScreenType.tablet;
    }

    return DeviceScreenType.mobile;
  }

  /// Get the device size category based on screen width, height, and aspect ratio
  DeviceSize getDeviceSize(MediaQueryData mediaQuery) {
    double deviceWidth = mediaQuery.size.width;
    double deviceHeight = mediaQuery.size.height;
    DeviceScreenType deviceType = getDeviceType(mediaQuery);

    switch (deviceType) {
    /// Enhanced mobile classification considering both width and height
    /// Based on Android device size classifications and common screen dimensions
    ///
    ///| Subcategory       | Width Range  | Height Range | Example Devices                                    |
    ///| ----------------- | ------------ | ------------ | ---------------------------------------------------|
    ///| **Small Mobile**  | ≤360px       | ≤640px       | Android emulators, older phones, compact devices   |
    ///| **Medium Mobile** | ≤414px       | ≤896px       | Standard modern phones, most Android devices       |
    ///| **Large Mobile**  | ≤500px       | Any          | Phablets, large phones, small tablets in portrait  |
    ///
      case DeviceScreenType.mobile:
        return _getMobileDeviceSize(deviceWidth, deviceHeight);

    ///| Subcategory       | Width Range    | Example Devices                               |
    ///| ----------------- | -------------- | --------------------------------------------- |
    ///| **Small Tablet**  | 501–768px   | iPad Mini (portrait), small Android tablets   |
    ///| **Medium Tablet** | 769–1024px  | iPad (10″), most standard tablets             |
    ///| **Large Tablet**  | 1025–1280px | iPad Pro 13″ (landscape), Galaxy Tab S9 Ultra |

    ///

      case DeviceScreenType.tablet:
        if (deviceWidth <= 768 && deviceWidth >= 501) {
          return DeviceSize.small;
        } else if (deviceWidth < 1025 && deviceWidth >= 769) {
          return DeviceSize.medium;
        } else if (deviceWidth <= 1280 && deviceWidth >= 1025) {
          return DeviceSize.large;
        } else {
          return DeviceSize.large;
        }

    ///| Subcategory        | Width Range    | Example Devices                            |
    ///| ------------------ | -------------- | ------------------------------------------ |
    ///| **Small Desktop**  | 1281–1439px | Small laptops (13–14″, low-res)            |
    ///| **Medium Desktop** | 1440–1919px | Full HD laptops, standard desktop monitors |
    ///| **Large Desktop**  | 1920px and up | WQHD/4K screens, ultra-wide, 27″+ displays |

      case DeviceScreenType.desktop:
        if (deviceWidth <= 1439 && deviceWidth >= 1281) {
          return DeviceSize.small;
        } else if (deviceWidth <= 1919 && deviceWidth >= 1440) {
          return DeviceSize.medium;
        } else if (deviceWidth <= 1439 && deviceWidth >= 1281) {
          return DeviceSize.large;
        } else {
          return DeviceSize.medium;
        }
    }
  }

  /// Enhanced mobile device size classification considering width, height, and aspect ratio
  /// This provides more accurate classification for Android devices
  DeviceSize _getMobileDeviceSize(double width, double height) {
    // Calculate aspect ratio (width/height)
    double aspectRatio = width / height;

    // Calculate screen area for additional context
    double screenArea = width * height;

    // Very small devices (old phones, compact devices)
    if (width <= 360 && height <= 640) {
      return DeviceSize.small;
    }

    // Small devices with narrow aspect ratios (older phones)
    if (width <= 375 && aspectRatio <= 0.6) {
      return DeviceSize.small;
    }

    // Medium devices (standard modern phones)
    if (width <= 414 && height <= 896) {
      // Check if it's a compact device based on area
      if (screenArea <= 230400) {
        // 360x640 = 230400
        return DeviceSize.small;
      }
      return DeviceSize.medium;
    }

    // Large devices (phablets, large phones)
    if (width <= 500) {
      return DeviceSize.large;
    }

    // Default to medium for edge cases
    return DeviceSize.medium;
  }

  /// Helper method to get sizing information without using the builder
  SizingInformation sizingInformation(BuildContext context) {
    var mediaQuery = MediaQuery.of(context);
    return SizingInformation(
      orientation: mediaQuery.orientation,
      deviceScreenType: getDeviceType(mediaQuery),
      deviceSize: getDeviceSize(mediaQuery),
      screenSize: mediaQuery.size,
      localWidgetSize: const Size(0, 0),
    );
  }
}

/// Class that contains information about the screen size and device type
class SizingInformation {
  final Orientation orientation;
  final DeviceScreenType deviceScreenType;
  final DeviceSize deviceSize;
  final Size screenSize;
  final Size localWidgetSize;

  SizingInformation({
    required this.orientation,
    required this.deviceScreenType,
    required this.deviceSize,
    required this.screenSize,
    required this.localWidgetSize,
  });

  /// Check if the current device is mobile
  bool get isMobile => deviceScreenType == DeviceScreenType.mobile;

  /// Check if the current device is tablet
  bool get isTablet => deviceScreenType == DeviceScreenType.tablet;

  /// Check if the current device is desktop
  bool get isDesktop => deviceScreenType == DeviceScreenType.desktop;

  // /// Check if the current device size is small
  // bool get isSmall => deviceSize == DeviceSize.small;

  // /// Check if the current device size is medium
  // bool get isMedium => deviceSize == DeviceSize.medium;

  // /// Check if the current device size is large
  // bool get isLarge => deviceSize == DeviceSize.large;

  /// Combined checks for device type and size
  /// Size 320-375
  bool get isSmallMobile => isMobile && deviceSize == DeviceSize.small;

  /// Size 376-425
  bool get isMediumMobile => isMobile && deviceSize == DeviceSize.medium;

  /// Size 426-500
  bool get isLargeMobile => isMobile && deviceSize == DeviceSize.large;

  /// Size 501-768
  bool get isSmallTablet => isTablet && deviceSize == DeviceSize.small;

  /// Size 769-1024
  bool get isMediumTablet => isTablet && deviceSize == DeviceSize.medium;

  /// Size 1025-1280
  bool get isLargeTablet => isTablet && deviceSize == DeviceSize.large;

  /// Size 1281-1439
  bool get isSmallDesktop => isDesktop && deviceSize == DeviceSize.small;

  /// Size 1440-1919
  bool get isMediumDesktop => isDesktop && deviceSize == DeviceSize.medium;

  /// Size 1920 and up
  bool get isLargeDesktop => isDesktop && deviceSize == DeviceSize.large;

  @override
  String toString() {
    return 'Orientation:$orientation DeviceType:${deviceScreenType.name} DeviceSize:${deviceSize.name} ScreenSize:$screenSize LocalWidgetSize:$localWidgetSize';
  }
}

/// Extension methods for easier responsive design
extension ResponsiveExtensions on BuildContext {
  /// Get sizing information
  SizingInformation get sizing {
    final responsiveBuilder = ResponsiveBuilder(builder: (context, sizing) => Container());
    return responsiveBuilder.sizingInformation(this);
  }

  /// Quick device type checks
  bool get isMobile => sizing.isMobile;

  bool get isTablet => sizing.isTablet;

  bool get isDesktop => sizing.isDesktop;

  /// Size checks
  // bool get isSmall => sizing.isSmallDesktop;
  // bool get isMedium => sizing.isMedium;
  // bool get isLarge => sizing.isLarge;

  /// Combined checks
  bool get isSmallMobile => sizing.isSmallMobile;

  bool get isMediumMobile => sizing.isMediumMobile;

  bool get isLargeMobile => sizing.isLargeMobile;

  bool get isSmallTablet => sizing.isSmallTablet;

  bool get isMediumTablet => sizing.isMediumTablet;

  bool get isLargeTablet => sizing.isLargeTablet;

  bool get isSmallDesktop => sizing.isSmallDesktop;

  bool get isMediumDesktop => sizing.isMediumDesktop;

  bool get isLargeDesktop => sizing.isLargeDesktop;
}
