import 'package:flutter/material.dart';

class WaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) 
  {
    Path path = Path();

    final startPoint = Offset(size.width * 0.1, 0);
    final topRight = Offset(size.width, 0);
    final bottomRight = Offset(size.width, size.height);

    path.moveTo(startPoint.dx, startPoint.dy);
    path.lineTo(topRight.dx, topRight.dy);
    path.lineTo(bottomRight.dx, bottomRight.dy);

    final waveWidth = (bottomRight.dx - startPoint.dx) / 2;
    final controlPoint1 = Offset(bottomRight.dx - waveWidth * 1.5, size.height * 1.5);
    final controlPoint2 = Offset(bottomRight.dx - waveWidth * 0.5, size.height * 0.7);

    path.cubicTo
    (
      controlPoint2.dx,
      controlPoint2.dy,
      controlPoint1.dx,
      controlPoint1.dy,
      startPoint.dx,
      startPoint.dy,
    );
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;

}