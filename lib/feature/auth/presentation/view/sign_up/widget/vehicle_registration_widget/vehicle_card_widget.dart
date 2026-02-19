import 'package:Captain/core/constants/app_imports.dart';

class VehicleCardWidget extends StatelessWidget {
  final String name;
  final bool isSelected;

  const VehicleCardWidget({super.key, required this.name, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    final double cardWidth = 123.w;
    final double cardHeight = 115.h;
    final double imageHeight = 114.h;
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        Container(
          width: cardWidth,
          height: cardHeight,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.r), color: isSelected ? AppTheme.whiteColor : AppTheme.greyLightColor),
          child: Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: EdgeInsets.only(bottom: 10.h),
              child: Text(
                name,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(color: isSelected ? AppTheme.textPrimaryColor : AppTheme.whiteColor, fontSize: 24.sp),
              ),
            ),
          ),
        ),
        Positioned(
          bottom: cardHeight - (imageHeight / 2) - 10.h,
          top: 10.h,
          left: (cardWidth - imageHeight) / 2,
          right: (cardWidth - imageHeight) / 2,
          child: Image.asset(
            name == 'Waw'
                ? AppAssets.autoImage
                : name == 'Moto'
                ? AppAssets.bikeImage
                : AppAssets.cabImage,
            height: imageHeight,
            width: imageHeight,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) => Icon(Icons.directions_car, size: 80.h, color: AppTheme.whiteColor),
          ),
        ),
      ],
    );
  }
}
