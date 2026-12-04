import '../entities/field.dart';

abstract interface class FieldRepository {
  Future<List<Field>> getFields();

  Future<Field> createField(Field field);

  Future<Field> updateField(Field field);

  Future<void> deleteField(String id);
}
