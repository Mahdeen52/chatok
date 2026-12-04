import '../../domain/entities/field.dart';
import '../../domain/entities/geo_point.dart';
import '../../domain/repositories/field_repository.dart';
import '../../domain/services/geo_math.dart';

/// In-memory repository for the frontend prototype. Swapping this for a
/// Supabase-backed implementation will not change the UI layer.
class MockFieldRepository implements FieldRepository {
  MockFieldRepository() : _fields = _seed();

  final List<Field> _fields;

  static List<Field> _seed() {
    final now = DateTime.now();
    return [
      Field(
        id: 'field-north',
        name: 'North paddy',
        boundary: GeoMath.rectangle(
          center: const GeoPoint(latitude: 23.8582, longitude: 90.2666),
          halfLatitude: 0.00025,
          halfLongitude: 0.00028,
        ),
        waterSource: WaterSource.both,
        locationLabel: 'Savar, Dhaka',
        createdAt: now.subtract(const Duration(days: 46)),
      ),
      Field(
        id: 'field-coastal',
        name: 'Coastal plot',
        boundary: GeoMath.rectangle(
          center: const GeoPoint(latitude: 22.745, longitude: 89.515),
          halfLatitude: 0.00018,
          halfLongitude: 0.00019,
        ),
        waterSource: WaterSource.rain,
        locationLabel: 'Batiaghata, Khulna',
        createdAt: now.subtract(const Duration(days: 31)),
      ),
      Field(
        id: 'field-garden',
        name: 'Kitchen garden',
        boundary: GeoMath.rectangle(
          center: const GeoPoint(latitude: 23.859, longitude: 90.269),
          halfLatitude: 0.0001,
          halfLongitude: 0.00011,
        ),
        waterSource: WaterSource.irrigation,
        locationLabel: 'Savar, Dhaka',
        createdAt: now.subtract(const Duration(days: 12)),
      ),
    ];
  }

  Future<void> _wait([int milliseconds = 320]) {
    return Future<void>.delayed(Duration(milliseconds: milliseconds));
  }

  @override
  Future<List<Field>> getFields() async {
    await _wait();
    return List<Field>.unmodifiable(_fields);
  }

  @override
  Future<Field> createField(Field field) async {
    await _wait(420);
    _fields.insert(0, field);
    return field;
  }

  @override
  Future<Field> updateField(Field field) async {
    await _wait(380);
    final index = _fields.indexWhere((item) => item.id == field.id);
    if (index != -1) _fields[index] = field;
    return field;
  }

  @override
  Future<void> deleteField(String id) async {
    await _wait(300);
    _fields.removeWhere((field) => field.id == id);
  }
}
