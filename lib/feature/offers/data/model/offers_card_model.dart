class OffersCardModel {
  final String discount;
  final String title;
  final String validTill;
  final String vehicleType;
  final String applicableFor;
  final bool isActive;

  OffersCardModel({
    required this.discount,
    required this.title,
    required this.validTill,
    required this.vehicleType,
    required this.applicableFor,
    required this.isActive,
  });

  OffersCardModel copyWith({
    String? discount,
    String? title,
    String? validTill,
    String? vehicleType,
    String? applicableFor,
    bool? isActive,
  }) {
    return OffersCardModel(
      discount: discount ?? this.discount,
      title: title ?? this.title,
      validTill: validTill ?? this.validTill,
      vehicleType: vehicleType ?? this.vehicleType,
      applicableFor: applicableFor ?? this.applicableFor,
      isActive: isActive ?? this.isActive,
    );
  }
}
