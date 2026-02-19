import 'package:flutter/material.dart';
import 'package:Captain/feature/offers/data/model/offers_card_model.dart';

class OffersProvider extends ChangeNotifier {
  final List<OffersCardModel> couponsList = [
    OffersCardModel(
      discount: '25% Off',
      title: 'Up To 10 Km From Walkover City Area',
      validTill: '21/12/2025',
      vehicleType: 'Sedan',
      applicableFor: 'Person',
      isActive: true,
    ),
    OffersCardModel(
      discount: '10% Off',
      title: 'Up To 5 Km From Central City Zone',
      validTill: '31/12/2025',
      vehicleType: 'Hatchback',
      applicableFor: 'Family',
      isActive: true,
    ),
    OffersCardModel(
      discount: 'Free Delivery',
      title: 'For all New Users within 8 Km radius',
      validTill: '15/01/2026',
      vehicleType: 'SUV',
      applicableFor: 'First Ride',
      isActive: true,
    ),
  ];

  void toggleCouponStatus(int index, bool value) {
    couponsList[index] = couponsList[index].copyWith(isActive: value);
    notifyListeners();
  }

  /// Edit offer screen Controllers
  final vehicleTypeController = TextEditingController();
  final discountController = TextEditingController();
  final startDateController = TextEditingController();
  final endDateController = TextEditingController();
  final seatController = TextEditingController();
  final kilometerController = TextEditingController();

  /// Edit offer screen Focus Nodes
  final vehicleTypeFocus = FocusNode();
  final discountFocus = FocusNode();
  final startDateFocus = FocusNode();
  final endDateFocus = FocusNode();
  final seatFocus = FocusNode();
  final kilometerFocus = FocusNode();
  bool activeStatus = true;

  void toggleSwitch(bool value) {
    activeStatus = value;
    notifyListeners();
  }

  void unfocusAll() {
    vehicleTypeFocus.unfocus();
    discountFocus.unfocus();
    startDateFocus.unfocus();
    endDateFocus.unfocus();
    seatFocus.unfocus();
    kilometerFocus.unfocus();
  }

  @override
  void dispose() {
    vehicleTypeController.dispose();
    discountController.dispose();
    startDateController.dispose();
    endDateController.dispose();
    seatController.dispose();
    kilometerController.dispose();
    vehicleTypeFocus.dispose();
    discountFocus.dispose();
    startDateFocus.dispose();
    endDateFocus.dispose();
    seatFocus.dispose();
    kilometerFocus.dispose();
    super.dispose();
  }
}
