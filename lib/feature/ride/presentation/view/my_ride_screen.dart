import 'package:Captain/core/constants/app_imports.dart';

class MyRideScreen extends StatefulWidget {
  const MyRideScreen({super.key});

  @override
  State<MyRideScreen> createState() => _MyRideScreenState();
}

class _MyRideScreenState extends State<MyRideScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: CustomBottomAppBar(),
      body: Consumer<BookRideProvider>(
        builder: (context, provider, _) {
          return Column(
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(20.w, 10.h, 20.w, 0),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(provider.tabs.length, (index) {
                      final bool isSelected = provider.selectedRideTab == index;
                      return GestureDetector(
                        onTap: () {
                          provider.changeRideTab(index);
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          curve: Curves.easeInOut,
                          padding: EdgeInsets.all(10.r),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.r),
                            color: isSelected
                                ? AppTheme.primaryColor
                                : Colors.transparent,
                          ),
                          child: Text(
                            provider.tabs[index],
                            style: theme.bodyLarge?.copyWith(
                              color: isSelected
                                  ? AppTheme.textPrimaryColor
                                  : AppTheme.whiteColor,
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              ),
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 50),
                  child: buildTabContent(provider.selectedRideTab),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget buildTabContent(int index) {
    switch (index) {
      case 0:
        return const PendingRideTab(key: ValueKey('Pending'));
      case 1:
        return const CompleteRideTab(key: ValueKey('Complete'));
      case 2:
        return const CancelRideTab(key: ValueKey('Cancel'));
      default:
        return const SizedBox();
    }
  }
}
