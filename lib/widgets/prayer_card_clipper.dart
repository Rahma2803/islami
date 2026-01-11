import 'package:flutter/material.dart';

class PrayerCardClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    final double curve = 40;
    final double topDip = 60;

    // Start top-left
    path.moveTo(0, curve);

    // Top-left outer curve
    path.quadraticBezierTo(0, 0, curve, 0);

    // Left top inward curve
    path.lineTo(size.width * 0.25 - curve, 0);
    path.quadraticBezierTo(
      size.width * 0.25,
      topDip,
      size.width * 0.5,
      topDip,
    );

    // Right top inward curve
    path.quadraticBezierTo(
      size.width * 0.75,
      topDip,
      size.width * 0.75 + curve,
      0,
    );

    // Top-right outer curve
    path.lineTo(size.width - curve, 0);
    path.quadraticBezierTo(
      size.width,
      0,
      size.width,
      curve,
    );

    // Right side
    path.lineTo(size.width, size.height - curve);

    // Bottom-right curve
    path.quadraticBezierTo(
      size.width,
      size.height,
      size.width - curve,
      size.height,
    );

    // Bottom side
    path.lineTo(curve, size.height);

    // Bottom-left curve
    path.quadraticBezierTo(
      0,
      size.height,
      0,
      size.height - curve,
    );

    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
