import 'package:Captain/core/common/widgets/no_data_found_widget.dart';
import 'package:Captain/core/constants/app_imports.dart';
import 'package:Captain/feature/offers/presentation/provider/offers_provider.dart';

class OfferScreen extends StatefulWidget {
  const OfferScreen({super.key});

  @override
  State<OfferScreen> createState() => _OfferScreenState();
}

class _OfferScreenState extends State<OfferScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomBottomAppBar(),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Consumer<OffersProvider>(
          builder: (context, provider, child) {
            return provider.couponsList.isEmpty ? NoDataFoundWidget():ListView.separated(
              separatorBuilder: (context, index) => Gap(20.h),
              padding: EdgeInsets.only(bottom: 130.h),
              itemCount: provider.couponsList.length,
              itemBuilder: (context, index) {
                final coupon = provider.couponsList[index];
                return GestureDetector(
                  onTap: () {},
                  child: CouponCard(
                    discount: coupon.discount,
                    title: coupon.title,
                    validTill: coupon.validTill,
                    vehicleType: coupon.vehicleType,
                    applicableFor: coupon.applicableFor,
                    isActive: coupon.isActive,
                    onToggle: (value) {
                      provider.toggleCouponStatus(index, value);
                    },
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
