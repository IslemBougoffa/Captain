import 'package:Captain/core/constants/app_imports.dart';
import 'package:Captain/feature/ride/presentation/view/widget/ride_list_widget.dart';

class CancelRideTab extends StatefulWidget {
  const CancelRideTab({super.key});

  @override
  State<CancelRideTab> createState() => _CancelRideTabState();
}

class _CancelRideTabState extends State<CancelRideTab> {
  @override
  Widget build(BuildContext context) {
    return Consumer<BookRideProvider>(
      builder: (context, rideProvider, _) {
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RideListWidget(
                rideList: rideProvider.cancelRideList,
                onTap: () {
                  context.pushNamed(Routes.cancelRideDetailScreen.name);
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
