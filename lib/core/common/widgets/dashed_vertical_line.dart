import 'package:flutter/material.dart';

class DashedVerticalLine extends StatelessWidget {
  final double height;
  final Color color;
  final double dashWidth;
  final double dashHeight;
  final double gapHeight;

  const DashedVerticalLine({
    super.key,
    required this.height,
    required this.color,
    this.dashWidth = 2.0,
    this.dashHeight = 4.0,
    this.gapHeight = 4.0,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: dashWidth,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(
          (height / (dashHeight + gapHeight)).floor(),
          (index) =>
              Container(width: dashWidth, height: dashHeight, color: color),
        ),
      ),
    );
  }
}
