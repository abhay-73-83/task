import 'package:flutter/material.dart';

class MetabillBackground extends StatelessWidget {
  const MetabillBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.infinite,
      painter: MetabillBackgroundPainter(),
    );
  }
}

class MetabillBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final blackPaint = Paint()..color = Colors.black;
    canvas.drawRect(Offset.zero & size, blackPaint);

    final rect = Rect.fromLTWH(
      -size.width * 0.45,
      -size.height * 0.70,
      size.width * 2.5,
      size.height * 1.25,
    );

    final bluePaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF5D82BD), Color(0xFF006CFF), Color(0xFF003B9E)],
      ).createShader(rect);

    canvas.drawOval(rect, bluePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
