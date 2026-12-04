import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/geo_point.dart';

/// A self-contained illustrative field map. It intentionally does not fetch
/// tiles so the prototype stays offline and key-free; the drawing, panning
/// scale and tap-to-draw behaviour stand in for the production map.
class FieldMapCanvas extends StatelessWidget {
  const FieldMapCanvas({
    super.key,
    required this.points,
    required this.center,
    this.interactive = false,
    this.onAddPoint,
    this.onRemovePoint,
    this.borderRadius = 20,
  });

  final List<GeoPoint> points;
  final GeoPoint center;
  final bool interactive;
  final ValueChanged<GeoPoint>? onAddPoint;
  final ValueChanged<int>? onRemovePoint;
  final double borderRadius;

  static const _latitudeSpan = 0.0015;
  static const _longitudeSpan = 0.0018;

  Offset _project(GeoPoint point, Size size) {
    final x = (point.longitude - center.longitude) / _longitudeSpan + 0.5;
    final y = 0.5 - (point.latitude - center.latitude) / _latitudeSpan;
    return Offset(x * size.width, y * size.height);
  }

  GeoPoint _unproject(Offset position, Size size) {
    final x = position.dx / size.width - 0.5;
    final y = position.dy / size.height - 0.5;
    return GeoPoint(
      latitude: center.latitude - y * _latitudeSpan,
      longitude: center.longitude + x * _longitudeSpan,
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final height = constraints.hasBoundedHeight
            ? constraints.maxHeight
            : 240.0;
        final size = Size(width, height);

        Widget canvas = CustomPaint(
          size: size,
          painter: _FieldMapPainter(points: points, center: center),
        );

        if (interactive) {
          canvas = MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTapUp: (details) {
                final local = details.localPosition;
                var closestIndex = -1;
                var closestDistance = double.infinity;
                for (var i = 0; i < points.length; i++) {
                  final distance =
                      (_project(points[i], size) - local).distance;
                  if (distance < closestDistance) {
                    closestDistance = distance;
                    closestIndex = i;
                  }
                }
                if (closestIndex != -1 && closestDistance <= 22) {
                  onRemovePoint?.call(closestIndex);
                } else {
                  onAddPoint?.call(_unproject(local, size));
                }
              },
              child: canvas,
            ),
          );
        }

        return ClipRRect(
          borderRadius: BorderRadius.circular(borderRadius),
          child: SizedBox(width: width, height: height, child: canvas),
        );
      },
    );
  }
}

class _FieldMapPainter extends CustomPainter {
  _FieldMapPainter({required this.points, required this.center});

  final List<GeoPoint> points;
  final GeoPoint center;

  static const _latitudeSpan = 0.0015;
  static const _longitudeSpan = 0.0018;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final rect = Offset.zero & size;

    canvas.drawRect(
      rect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFF0F4E9), Color(0xFFE5EDDA)],
        ).createShader(rect),
    );

    _paintGrid(canvas, size);
    _paintFieldPatches(canvas, size);
    _paintRiver(canvas, size);
    _paintRoads(canvas, size);
    _paintTrees(canvas, size);

    final projected = [
      for (final point in points)
        Offset(
          ((point.longitude - center.longitude) / _longitudeSpan + 0.5) * w,
          (0.5 - (point.latitude - center.latitude) / _latitudeSpan) * h,
        ),
    ];

    if (projected.length >= 3) {
      final path = Path()..moveTo(projected.first.dx, projected.first.dy);
      for (final point in projected.skip(1)) {
        path.lineTo(point.dx, point.dy);
      }
      path.close();
      canvas.drawPath(
        path,
        Paint()..color = AppColors.canopy.withValues(alpha: 0.18),
      );
      canvas.drawPath(
        path,
        Paint()
          ..color = Colors.white.withValues(alpha: 0.85)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 5
          ..strokeJoin = StrokeJoin.round,
      );
      canvas.drawPath(
        path,
        Paint()
          ..color = AppColors.canopy
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.4
          ..strokeJoin = StrokeJoin.round,
      );
    } else if (projected.length == 2) {
      canvas.drawLine(
        projected[0],
        projected[1],
        Paint()
          ..color = AppColors.canopy
          ..strokeWidth = 2.4
          ..strokeCap = StrokeCap.round,
      );
    }

    for (final point in projected) {
      canvas.drawCircle(
        point,
        6,
        Paint()..color = Colors.white,
      );
      canvas.drawCircle(
        point,
        6,
        Paint()
          ..color = AppColors.canopy
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2,
      );
      canvas.drawCircle(point, 2.2, Paint()..color = AppColors.canopy);
    }

    if (projected.isEmpty) {
      _paintCenterPin(canvas, Offset(w / 2, h / 2));
    }

    if (w >= 130) {
      _paintCompass(canvas, size);
      _paintScale(canvas, size);
    }
  }

  void _paintGrid(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFD9E3D0).withValues(alpha: 0.7)
      ..strokeWidth = 0.8;
    const step = 26.0;
    for (var x = step; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (var y = step; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  void _paintFieldPatches(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final patches = [
      (
        rect: Rect.fromLTWH(w * 0.04, h * 0.07, w * 0.30, h * 0.23),
        color: const Color(0xFFDCE8C8),
      ),
      (
        rect: Rect.fromLTWH(w * 0.66, h * 0.05, w * 0.31, h * 0.20),
        color: const Color(0xFFD3E2BD),
      ),
      (
        rect: Rect.fromLTWH(w * 0.06, h * 0.61, w * 0.27, h * 0.28),
        color: const Color(0xFFE0EBCF),
      ),
      (
        rect: Rect.fromLTWH(w * 0.58, h * 0.64, w * 0.38, h * 0.27),
        color: const Color(0xFFD6E5C2),
      ),
    ];

    for (final patch in patches) {
      final rounded = RRect.fromRectAndRadius(
        patch.rect,
        const Radius.circular(8),
      );
      canvas.drawRRect(rounded, Paint()..color = patch.color);
      canvas.drawRRect(
        rounded,
        Paint()
          ..color = const Color(0xFFC3D5AC)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1,
      );
      final rowPaint = Paint()
        ..color = const Color(0xFFB9CD9F).withValues(alpha: 0.55)
        ..strokeWidth = 0.9;
      for (var y = patch.rect.top + 7; y < patch.rect.bottom; y += 7) {
        canvas.drawLine(
          Offset(patch.rect.left + 3, y),
          Offset(patch.rect.right - 3, y),
          rowPaint,
        );
      }
    }
  }

  void _paintRiver(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final river = Path()
      ..moveTo(-w * 0.05, h * 0.34)
      ..cubicTo(w * 0.22, h * 0.40, w * 0.26, h * 0.60, w * 0.50, h * 0.70)
      ..cubicTo(w * 0.72, h * 0.79, w * 0.78, h * 0.90, w * 1.05, h * 0.94);

    canvas.drawPath(
      river,
      Paint()
        ..color = const Color(0xFFC6E0E9)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 30
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawPath(
      river,
      Paint()
        ..color = const Color(0xFFDCEEF5)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 19
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawPath(
      river,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.45)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round,
    );
  }

  void _paintRoads(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final roadA = Path()
      ..moveTo(-w * 0.05, h * 0.49)
      ..quadraticBezierTo(w * 0.48, h * 0.42, w * 1.05, h * 0.20);
    final roadB = Path()
      ..moveTo(w * 0.50, -h * 0.05)
      ..quadraticBezierTo(w * 0.47, h * 0.50, w * 0.40, h * 1.05);

    void drawRoad(Path path) {
      canvas.drawPath(
        path,
        Paint()
          ..color = Colors.white.withValues(alpha: 0.92)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 11
          ..strokeCap = StrokeCap.round,
      );
      canvas.drawPath(
        path,
        Paint()
          ..color = const Color(0xFFE3D8C3)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.2,
      );
    }

    drawRoad(roadA);
    drawRoad(roadB);
  }

  void _paintTrees(Canvas canvas, Size size) {
    const positions = [
      (0.17, 0.36),
      (0.20, 0.40),
      (0.23, 0.36),
      (0.38, 0.16),
      (0.41, 0.20),
      (0.55, 0.32),
      (0.58, 0.28),
      (0.86, 0.34),
      (0.90, 0.38),
      (0.34, 0.86),
      (0.30, 0.90),
      (0.77, 0.55),
      (0.80, 0.51),
    ];
    for (final (x, y) in positions) {
      final center = Offset(size.width * x, size.height * y);
      canvas.drawCircle(
        center,
        5.5,
        Paint()..color = const Color(0xFF8AAE73).withValues(alpha: 0.35),
      );
      canvas.drawCircle(
        center,
        2.6,
        Paint()..color = const Color(0xFF6F9559).withValues(alpha: 0.8),
      );
    }
  }

  void _paintCenterPin(Canvas canvas, Offset center) {
    canvas.drawCircle(
      center,
      19,
      Paint()..color = AppColors.canopy.withValues(alpha: 0.12),
    );
    canvas.drawCircle(
      center,
      9,
      Paint()..color = Colors.white,
    );
    canvas.drawCircle(
      center,
      9,
      Paint()
        ..color = AppColors.canopy
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
    canvas.drawCircle(center, 3.2, Paint()..color = AppColors.canopy);
  }

  void _paintCompass(Canvas canvas, Size size) {
    final center = Offset(size.width - 18, 20);
    canvas.drawCircle(
      center,
      11,
      Paint()..color = Colors.white.withValues(alpha: 0.85),
    );
    _drawText(
      canvas,
      'N',
      Offset(center.dx - 4, center.dy - 8),
      color: AppColors.inkMuted,
      fontSize: 10,
      weight: FontWeight.w700,
    );
    final arrow = Path()
      ..moveTo(center.dx, center.dy - 7)
      ..lineTo(center.dx + 2.5, center.dy - 2)
      ..lineTo(center.dx - 2.5, center.dy - 2)
      ..close();
    canvas.drawPath(arrow, Paint()..color = AppColors.canopy);
  }

  void _paintScale(Canvas canvas, Size size) {
    const barWidth = 58.0;
    final metersPerPixel =
        (_longitudeSpan * 101800) / size.width;
    final meters = math.max(5, ((barWidth * metersPerPixel) / 5).round() * 5);

    final start = Offset(14, size.height - 16);
    final end = Offset(start.dx + barWidth, start.dy);
    final paint = Paint()
      ..color = AppColors.ink.withValues(alpha: 0.55)
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round;

    canvas.drawRect(
      Rect.fromLTWH(8, size.height - 38, barWidth + 30, 30),
      Paint()..color = Colors.white.withValues(alpha: 0.66),
    );
    canvas.drawLine(start, end, paint);
    canvas.drawLine(
      Offset(start.dx, start.dy - 3),
      Offset(start.dx, start.dy + 3),
      paint,
    );
    canvas.drawLine(
      Offset(end.dx, end.dy - 3),
      Offset(end.dx, end.dy + 3),
      paint,
    );
    _drawText(
      canvas,
      '$meters m',
      Offset(start.dx, start.dy - 15),
      color: AppColors.ink.withValues(alpha: 0.65),
      fontSize: 8.5,
      weight: FontWeight.w600,
    );
  }

  void _drawText(
    Canvas canvas,
    String text,
    Offset offset, {
    required Color color,
    required double fontSize,
    FontWeight weight = FontWeight.w500,
  }) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          fontFamily: 'HindSiliguri',
          fontSize: fontSize,
          fontWeight: weight,
          color: color,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    painter.paint(canvas, offset);
  }

  @override
  bool shouldRepaint(_FieldMapPainter oldDelegate) {
    return oldDelegate.points != points || oldDelegate.center != center;
  }
}
