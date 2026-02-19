import 'package:Captain/core/constants/app_imports.dart';
import 'package:Captain/feature/ride/presentation/view/widget/ride_list_widget.dart';

class CompleteRideTab extends StatefulWidget {
  const CompleteRideTab({super.key});

  @override
  State<CompleteRideTab> createState() => _CompleteRideTabState();
}

class _CompleteRideTabState extends State<CompleteRideTab> {
  @override
  Widget build(BuildContext context) {
    return Consumer<BookRideProvider>(
      builder: (context, rideProvider, _) {
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RideListWidget(
                rideList: rideProvider.completeRideList,
                onTap: () {
                  context.pushNamed(Routes.completeRideDetailScreen.name);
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
