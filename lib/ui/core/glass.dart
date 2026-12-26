import 'dart:ui';

import 'package:flutter/material.dart';

/// Latar gradasi lembut ala wallpaper iOS; memberi "sesuatu untuk diburamkan"
/// oleh [BackdropFilter] pada lapisan kaca.
class NusaBackground extends StatelessWidget {
  const NusaBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            Color(0xFFEAF2FF),
            Color(0xFFF1E8FF),
            Color(0xFFFCE8F3),
          ],
        ),
      ),
      child: child,
    );
  }
}

/// Permukaan kaca buram (liquid glass): blur latar + lapisan tipis putih
/// + garis tepi putih + bayangan halus.
class GlassContainer extends StatelessWidget {
  const GlassContainer({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.radius = 24,
    this.blur = 24,
    this.tint = Colors.white,
    this.tintOpacity = 0.55,
    this.borderOpacity = 0.7,
    this.boxShadow = const <BoxShadow>[],
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final double blur;
  final Color tint;
  final double tintOpacity;
  final double borderOpacity;
  final List<BoxShadow> boxShadow;

  @override
  Widget build(BuildContext context) {
    final BorderRadius br = BorderRadius.circular(radius);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: br,
        boxShadow: boxShadow,
      ),
      child: ClipRRect(
        borderRadius: br,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
          child: Container(
            padding: padding,
            decoration: BoxDecoration(
              color: tint.withOpacity(tintOpacity),
              borderRadius: br,
              border: Border.all(
                color: Colors.white.withOpacity(borderOpacity),
                width: 1.2,
              ),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}