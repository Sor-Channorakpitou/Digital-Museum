import 'package:digital_museum/data/gallery_data.dart';
import 'package:digital_museum/models/gallery.dart';

class GalleryService {
  final List<Gallery> galleries = [galleryFunan, galleryChenla, galleryAngkor];

  Gallery? getById(String id) => galleries.where((g) => g.id == id).firstOrNull;
}
