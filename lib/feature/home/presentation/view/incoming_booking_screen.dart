import 'package:Captain/core/constants/app_imports.dart';
import 'package:Captain/feature/ride/presentation/view/widget/ride_list_widget.dart';

class IncomingBookingScreen extends StatefulWidget {
  const IncomingBookingScreen({super.key});

  @override
  State<IncomingBookingScreen> createState() => _IncomingBookingScreenState();
}

class _IncomingBookingScreenState extends State<IncomingBookingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: AppString.incomingBooking),
      body: Consumer<HomeProvider>(
        builder: (context, provider, child) {
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RideListWidget(
                  rideList: provider.incomingBookingList,
                  onIgnore: () {},
                  onAccept: () {
                    context.pushNamed(Routes.pickUpScreen.name);
                  },
                  showProgressAndButtons: true,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
