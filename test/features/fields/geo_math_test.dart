import 'package:chatok/features/fields/domain/entities/geo_point.dart';
import 'package:chatok/features/fields/domain/services/geo_math.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('rectangle area matches the expected hectares', () {
    final points = GeoMath.rectangle(
      center: const GeoPoint(latitude: 23.8582, longitude: 90.2666),
      halfLatitude: 0.00025,
      halfLongitude: 0.00028,
    );

    expect(points, hasLength(4));
    expect(GeoMath.polygonAreaHectares(points), closeTo(0.315, 0.01));
  });

  test('fewer than three points have no area', () {
    const points = [
      GeoPoint(latitude: 23.8582, longitude: 90.2666),
      GeoPoint(latitude: 23.8583, longitude: 90.2667),
    ];
    expect(GeoMath.polygonAreaHectares(points), 0);
  });

  test('centroid falls in the middle of the rectangle', () {
    final points = GeoMath.rectangle(
      center: const GeoPoint(latitude: 23.8582, longitude: 90.2666),
      halfLatitude: 0.00025,
      halfLongitude: 0.00028,
    );
    final centroid = GeoMath.centroid(points);
    expect(centroid.latitude, closeTo(23.8582, 1e-9));
    expect(centroid.longitude, closeTo(90.2666, 1e-9));
  });
}
