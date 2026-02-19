class VehicleModel {
  final String name;
  final String asset;

  VehicleModel({required this.name, required this.asset});
}

class RideOptionModel {
  final String title;
  final String passenger;
  final String price;
  final String distance;
  final String imagePath;
  final String eta;
  bool isSelected;

  RideOptionModel({
    required this.title,
    required this.passenger,
    required this.price,
    required this.distance,
    required this.imagePath,
    required this.eta,
    this.isSelected = false,
  });
}
