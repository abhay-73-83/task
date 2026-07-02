import 'package:flutter/material.dart';

class BlurBackground extends StatelessWidget {
  const BlurBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(color: Colors.black),

        Positioned(top: -80, right: -120, child: _GlowCircle(size: 360)),

        Positioned(bottom: -80, left: -110, child: _GlowCircle(size: 260)),

        Positioned(bottom: 120, right: -80, child: _GlowCircle(size: 230)),
      ],
    );
  }
}

class _GlowCircle extends StatelessWidget {
  final double size;

  const _GlowCircle({required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Color(0xFF006CFF),
            blurRadius: 130,
            spreadRadius: 35,
          ),
        ],
      ),
    );
  }
}
