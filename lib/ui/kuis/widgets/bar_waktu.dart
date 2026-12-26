import 'dart:ui';

import 'package:flutter/material.dart';

import '../../core/motion.dart';

/// Bar waktu 15 detik yang digerakkan oleh [AnimationController] (eksplisit)
/// milik KuisScreen, dibalut gaya kaca.
class BarWaktu extends StatelessWidget {
  const BarWaktu({super.key, required this.animation});

  final Animation<double> animation;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (BuildContext context, Widget? _) {
        final double sisa = (1 - animation.value).clamp(0.0, 1.0);
        final Color warna = sisa > 0.33
            ? const Color(0xFF007AFF)
            : const Color(0xFFFF3B30);

        return ClipRRect(
          borderRadius: BorderRadius.circular(99),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
            child: Container(
              height: 12,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.5),
                borderRadius: BorderRadius.circular(99),
                border: Border.all(
                  color: Colors.white.withOpacity(0.75),
                  width: 1.2,
                ),
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: FractionallySizedBox(
                  widthFactor: sisa,
                  heightFactor: 1,
                  child: AnimatedContainer(
                    duration: Motion.durasi(context, Motion.cepat),
                    decoration: BoxDecoration(
                      color: warna,
                      borderRadius: BorderRadius.circular(99),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}