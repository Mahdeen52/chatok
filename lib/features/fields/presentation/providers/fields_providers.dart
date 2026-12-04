import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/mock_field_repository.dart';
import '../../domain/entities/field.dart';
import '../../domain/repositories/field_repository.dart';

final fieldRepositoryProvider = Provider<FieldRepository>(
  (ref) => MockFieldRepository(),
);

final fieldsProvider =
    AsyncNotifierProvider<FieldsController, List<Field>>(FieldsController.new);

class FieldsController extends AsyncNotifier<List<Field>> {
  @override
  Future<List<Field>> build() {
    return ref.watch(fieldRepositoryProvider).getFields();
  }

  Future<Field> createField(Field field) async {
    final created = await ref.read(fieldRepositoryProvider).createField(field);
    final current = state.value ?? const <Field>[];
    state = AsyncData([created, ...current]);
    return created;
  }

  Future<void> updateField(Field field) async {
    final updated = await ref.read(fieldRepositoryProvider).updateField(field);
    final current = state.value ?? const <Field>[];
    state = AsyncData([
      for (final item in current) item.id == updated.id ? updated : item,
    ]);
  }

  Future<void> deleteField(String id) async {
    await ref.read(fieldRepositoryProvider).deleteField(id);
    final current = state.value ?? const <Field>[];
    state = AsyncData(current.where((field) => field.id != id).toList());
    if (ref.read(selectedFieldIdProvider) == id) {
      ref.read(selectedFieldIdProvider.notifier).select(null);
    }
  }
}

final selectedFieldIdProvider =
    NotifierProvider<SelectedFieldController, String?>(
      SelectedFieldController.new,
    );

class SelectedFieldController extends Notifier<String?> {
  @override
  String? build() => null;

  void select(String? fieldId) {
    state = fieldId;
  }
}

Field? _findField(List<Field> fields, String id) {
  for (final field in fields) {
    if (field.id == id) return field;
  }
  return null;
}

final fieldByIdProvider = Provider.family<Field?, String>((ref, fieldId) {
  final fields = ref.watch(fieldsProvider).value ?? const <Field>[];
  return _findField(fields, fieldId);
});

/// The field the app is currently focused on. Falls back to the first field
/// so advice, weather and alerts always have a sensible target.
final selectedFieldProvider = Provider<Field?>((ref) {
  final fields = ref.watch(fieldsProvider).value ?? const <Field>[];
  if (fields.isEmpty) return null;
  final selectedId = ref.watch(selectedFieldIdProvider);
  if (selectedId != null) {
    final selected = _findField(fields, selectedId);
    if (selected != null) return selected;
  }
  return fields.first;
});
