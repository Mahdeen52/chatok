import 'package:flutter/material.dart';

import '../l10n/l10n_extension.dart';
import '../theme/app_colors.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({
    super.key,
    this.size = 56,
    this.showWordmark = false,
    this.showTagline = false,
    this.wordmarkColor,
    this.taglineColor,
    this.markColor = Colors.white,
  });

  final double size;
  final bool showWordmark;
  final bool showTagline;
  final Color? wordmarkColor;
  final Color? taglineColor;
  final Color markColor;

  @override
  Widget build(BuildContext context) {
    final mark = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: AppColors.canopyGradient,
        borderRadius: BorderRadius.circular(size * 0.3),
        boxShadow: [
          BoxShadow(
            color: AppColors.canopy.withValues(alpha: 0.3),
            blurRadius: size * 0.4,
            offset: Offset(0, size * 0.14),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(size * 0.16),
        child: CustomPaint(painter: _ChatokMarkPainter(color: markColor)),
      ),
    );

    if (!showWordmark && !showTagline) return mark;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        mark,
        if (showWordmark) ...[
          SizedBox(height: size * 0.26),
          Text(
            context.l10n.appName,
            style: TextStyle(
              fontSize: size * 0.44,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.6,
              color: wordmarkColor ?? AppColors.ink,
            ),
          ),
        ],
        if (showTagline) ...[
          const SizedBox(height: 4),
          Text(
            context.l10n.appTagline,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12.5,
              height: 1.4,
              color: taglineColor ?? AppColors.inkMuted,
            ),
          ),
        ],
      ],
    );
  }
}

class _ChatokMarkPainter extends CustomPainter {
  const _ChatokMarkPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final leafPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final stemPaint = Paint()
      ..color = color.withValues(alpha: 0.9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.055
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
      Offset(w * 0.5, h * 0.84),
      Offset(w * 0.5, h * 0.42),
      stemPaint,
    );

    final rightLeaf = Path()
      ..moveTo(w * 0.5, h * 0.58)
      ..quadraticBezierTo(w * 0.62, h * 0.28, w * 0.9, h * 0.2)
      ..quadraticBezierTo(w * 0.84, h * 0.52, w * 0.5, h * 0.58)
      ..close();
    canvas.drawPath(rightLeaf, leafPaint);

    final leftLeaf = Path()
      ..moveTo(w * 0.5, h * 0.66)
      ..quadraticBezierTo(w * 0.36, h * 0.44, w * 0.1, h * 0.42)
      ..quadraticBezierTo(w * 0.18, h * 0.66, w * 0.5, h * 0.66)
      ..close();
    canvas.drawPath(
      leftLeaf,
      Paint()..color = color.withValues(alpha: 0.72),
    );

    final drop = Path()
      ..moveTo(w * 0.78, h * 0.62)
      ..cubicTo(w * 0.69, h * 0.73, w * 0.67, h * 0.82, w * 0.78, h * 0.84)
      ..cubicTo(w * 0.89, h * 0.82, w * 0.87, h * 0.73, w * 0.78, h * 0.62)
      ..close();
    canvas.drawPath(drop, Paint()..color = color.withValues(alpha: 0.9));
  }

  @override
  bool shouldRepaint(_ChatokMarkPainter oldDelegate) =>
      oldDelegate.color != color;
}
