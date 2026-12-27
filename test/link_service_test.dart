import 'package:digital_museum/data/exhibit_data.dart';
import 'package:digital_museum/services/link_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late LinkService service;

  setUp(() => service = LinkService());

  group('LinkService', () {
    test('loads links successfully', () {
      expect(service.links, isNotEmpty);
    });

    test('getNeighbors returns connected links', () {
      final result = service.getNeighbors(exhibitAngkorWat.id);
      expect(result, isNotEmpty);
    });
  });
}
