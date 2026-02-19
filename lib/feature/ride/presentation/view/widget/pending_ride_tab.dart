import 'package:Captain/core/constants/app_imports.dart';
import 'package:Captain/feature/ride/presentation/view/widget/ride_list_widget.dart';

class PendingRideTab extends StatefulWidget {
  const PendingRideTab({super.key});

  @override
  State<PendingRideTab> createState() => _PendingRideTabState();
}

class _PendingRideTabState extends State<PendingRideTab> {
  @override
  Widget build(BuildContext context) {
    return Consumer<BookRideProvider>(
      builder: (context, rideProvider, _) {
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RideListWidget(
                rideList: rideProvider.pendingRideList,
                showProgressAndButtons: true,
                onIgnore: () {},
                onAccept: () {
                  context.pushNamed(Routes.pickUpScreen.name);
                },
              ),
              Gap(180.h),
            ],
          ),
        );
      },
    );
  }
}
