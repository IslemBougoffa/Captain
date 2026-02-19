import 'package:flutter/material.dart';

class TicketClipper extends CustomClipper<Path> {
  final double holeRadius;
  final double cornerRadius;
  final double cutoutY;

  TicketClipper({
    this.holeRadius = 15,
    this.cornerRadius = 10,
    required this.cutoutY,
  });

  @override
  Path getClip(Size size) {
    Path path = Path();

    // 1. Create the base shape: a Rounded Rectangle
    RRect rRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Radius.circular(cornerRadius),
    );
    path.addRRect(rRect);

    // 2. Create the shape for the cutouts
    Path holePath = Path();

    // Left cutout - centered at x=0, and the provided cutoutY
    holePath.addOval(
      Rect.fromCircle(center: Offset(0, cutoutY), radius: holeRadius),
    );

    // Right cutout - centered at x=size.width, and the provided cutoutY
    holePath.addOval(
      Rect.fromCircle(center: Offset(size.width, cutoutY), radius: holeRadius),
    );

    // 3. Subtract the cutouts from the base rounded rectangle
    return Path.combine(PathOperation.difference, path, holePath);
  }

  @override
  bool shouldReclip(TicketClipper oldClipper) =>
      oldClipper.holeRadius != holeRadius ||
      oldClipper.cornerRadius != cornerRadius ||
      oldClipper.cutoutY != cutoutY;
}
