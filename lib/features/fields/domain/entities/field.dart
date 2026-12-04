import '../services/geo_math.dart';
import 'geo_point.dart';

enum WaterSource { rain, irrigation, both, none }

class Field {
  const Field({
    required this.id,
    required this.name,
    required this.boundary,
    required this.waterSource,
    required this.locationLabel,
    required this.createdAt,
  });

  final String id;
  final String name;
  final List<GeoPoint> boundary;
  final WaterSource waterSource;
  final String locationLabel;
  final DateTime createdAt;

  double get areaHectares => GeoMath.polygonAreaHectares(boundary);

  GeoPoint get centroid => GeoMath.centroid(boundary);

  bool get isMapped => boundary.length >= 3;

  Field copyWith({
    String? name,
    List<GeoPoint>? boundary,
    WaterSource? waterSource,
    String? locationLabel,
  }) {
    return Field(
      id: id,
      name: name ?? this.name,
      boundary: boundary ?? this.boundary,
      waterSource: waterSource ?? this.waterSource,
      locationLabel: locationLabel ?? this.locationLabel,
      createdAt: createdAt,
    );
  }
}
