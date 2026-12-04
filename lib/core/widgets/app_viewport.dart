import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Keeps the mobile layout intact when the prototype is opened on a laptop
/// browser: the app runs inside a phone-sized frame on wide screens.
class AppViewport extends StatelessWidget {
  const AppViewport({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 760) return child;

        final height = math.max(
          360.0,
          math.min(constraints.maxHeight - 48, 900.0),
        );

        return DecoratedBox(
          decoration: const BoxDecoration(gradient: AppColors.heroGradient),
          child: Stack(
            children: [
              Positioned(
                top: -140,
                right: -100,
                child: _Glow(
                  size: 380,
                  color: AppColors.leaf.withValues(alpha: 0.22),
                ),
              ),
              Positioned(
                bottom: -180,
                left: -120,
                child: _Glow(
                  size: 460,
                  color: AppColors.water.withValues(alpha: 0.3),
                ),
              ),
              Center(
                child: Container(
                  width: 460,
                  height: height,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.38),
                        blurRadius: 70,
                        spreadRadius: 4,
                        offset: const Offset(0, 26),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(30),
                    child: Material(color: AppColors.mist, child: child),
                  ),
                ),
              ),
              Positioned(
                bottom: 16,
                left: 0,
                right: 0,
                child: Center(
                  child: Text(
                    'chatok  ·  aethermind 2026',
                    style: TextStyle(
                      fontSize: 10,
                      letterSpacing: 1.6,
                      fontWeight: FontWeight.w500,
                      color: Colors.white.withValues(alpha: 0.34),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _Glow extends StatelessWidget {
  const _Glow({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [color, color.withValues(alpha: 0)],
        ),
      ),
    );
  }
}
