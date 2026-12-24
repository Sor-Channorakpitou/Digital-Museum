import 'package:digital_museum/services/gallery_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late GalleryService service;

  setUp(() => service = GalleryService());

  group('GalleryService', () {
    test('loads galleries successfully', () {
      expect(service.galleries, isNotEmpty);
    });

    test('getById returns correct gallery', () {
      final gallery = service.galleries.first;
      expect(service.getById(gallery.id), equals(gallery));
    });
  });
}
