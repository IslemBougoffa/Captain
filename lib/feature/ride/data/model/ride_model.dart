class RideModel {
  final String id;
  final String driverName;
  final String driverImage;
  final double rating;
  final double fare;
  final String pickupLocation;
  final String dropLocation;
  final double pickupDistance;
  final double dropDistance;
  double progress;

  RideModel({
    required this.id,
    required this.driverName,
    required this.driverImage,
    required this.rating,
    required this.fare,
    required this.pickupLocation,
    required this.dropLocation,
    required this.pickupDistance,
    required this.dropDistance,
    this.progress = 0.6,
  });
}
