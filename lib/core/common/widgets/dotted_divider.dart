import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:Captain/core/theme/app_theme.dart';

class DottedDivider extends StatelessWidget {
  final double padding;

  const DottedDivider({super.key, this.padding = 15});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: padding.w),
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          const double dashWidth = 5.0;
          const double dashSpace = 4.0;
          final boxWidth = constraints.constrainWidth();
          final dashCount = (boxWidth / (dashWidth + dashSpace)).floor();
          return Flex(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            direction: Axis.horizontal,
            children: List.generate(dashCount, (_) {
              return Container(
                width: dashWidth,
                height: 1,
                color: AppTheme.greyDarkColor,
              );
            }),
          );
        },
      ),
    );
  }
}
