import 'package:digital_museum/services/reference_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late ReferenceService service;

  setUp(() => service = ReferenceService());

  group('ReferenceService', () {
    test('loads references successfully', () {
      expect(service.references, isNotEmpty);
    });

    test('getByIds returns matching references', () {
      final ids = [service.references.first.id];
      final result = service.getByIds(ids);
      expect(result, hasLength(1));
    });
  });
}
