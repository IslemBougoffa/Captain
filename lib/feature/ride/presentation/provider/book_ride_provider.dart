import 'package:Captain/core/constants/app_imports.dart';
import 'package:Captain/feature/ride/data/model/ride_model.dart';

class BookRideProvider extends ChangeNotifier {
  int selectedRideTab = 0;
  final tabs = [
    AppString.pendingRide,
    AppString.completeRide,
    AppString.cancelRide,
  ];

  void changeRideTab(int index) {
    selectedRideTab = index;
    notifyListeners();
  }

  final List<RideModel> pendingRideList = [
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

  final List<RideModel> completeRideList = [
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
    ),
  ];

  final List<RideModel> cancelRideList = [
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
    ),
  ];
}
