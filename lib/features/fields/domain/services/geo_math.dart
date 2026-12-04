import 'dart:math' as math;

import '../entities/geo_point.dart';

abstract final class GeoMath {
  static const demoCenter = GeoPoint(latitude: 23.8582, longitude: 90.2666);

  static double polygonAreaHectares(List<GeoPoint> points) {
    if (points.length < 3) return 0;
    final meanLatitude =
        points.map((point) => point.latitude).reduce((a, b) => a + b) /
        points.length;
    final metersPerDegreeLongitude =
        111320 * math.cos(meanLatitude * math.pi / 180);
    const metersPerDegreeLatitude = 110570.0;

    var twiceArea = 0.0;
    for (var i = 0; i < points.length; i++) {
      final current = points[i];
      final next = points[(i + 1) % points.length];
      final x1 = current.longitude * metersPerDegreeLongitude;
      final y1 = current.latitude * metersPerDegreeLatitude;
      final x2 = next.longitude * metersPerDegreeLongitude;
      final y2 = next.latitude * metersPerDegreeLatitude;
      twiceArea += x1 * y2 - x2 * y1;
    }
    final squareMeters = twiceArea.abs() / 2;
    return squareMeters / 10000;
  }

  static GeoPoint centroid(List<GeoPoint> points) {
    if (points.isEmpty) return demoCenter;
    final latitude =
        points.map((point) => point.latitude).reduce((a, b) => a + b) /
        points.length;
    final longitude =
        points.map((point) => point.longitude).reduce((a, b) => a + b) /
        points.length;
    return GeoPoint(latitude: latitude, longitude: longitude);
  }

  static List<GeoPoint> rectangle({
    required GeoPoint center,
    required double halfLatitude,
    required double halfLongitude,
  }) {
    return [
      GeoPoint(
        latitude: center.latitude - halfLatitude,
        longitude: center.longitude - halfLongitude,
      ),
      GeoPoint(
        latitude: center.latitude - halfLatitude,
        longitude: center.longitude + halfLongitude,
      ),
      GeoPoint(
        latitude: center.latitude + halfLatitude,
        longitude: center.longitude + halfLongitude,
      ),
      GeoPoint(
        latitude: center.latitude + halfLatitude,
        longitude: center.longitude - halfLongitude,
      ),
    ];
  }
}
