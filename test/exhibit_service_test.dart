import 'package:digital_museum/data/gallery_data.dart';
import 'package:digital_museum/services/exhibit_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late ExhibitService service;

  setUp(() => service = ExhibitService());

  group('ExhibitService', () {
    test('loads exhibits successfully', () {
      expect(service.exhibits, isNotEmpty);
    });

    test('getById returns correct exhibit', () {
      final exhibit = service.exhibits.first;
      expect(service.getById(exhibit.id), equals(exhibit));
    });

    test('getByGallery filters exhibits correctly', () {
      final result = service.getByGallery(galleryAngkor.id);
      expect(result, isNotEmpty);
      expect(result.every((e) => e.galleryId == galleryAngkor.id), isTrue);
    });
  });
}
