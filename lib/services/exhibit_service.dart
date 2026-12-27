import 'package:digital_museum/data/exhibit_data.dart';
import 'package:digital_museum/models/exhibit.dart';

class ExhibitService {
  final List<Exhibit> exhibits = [
    exhibitOcEo,
    exhibitAngkorBorei,
    exhibitWatPhu,
    exhibitJayavarmanI,
    exhibitSamborPreiKuk,
    exhibitAngkorWat,
    exhibitBayon,
    exhibitJayavarmanVII,
    exhibitTaProhm,
    exhibitBanteaySrei,
  ];

  Exhibit? getById(String id) => exhibits.where((e) => e.id == id).firstOrNull;

  List<Exhibit> getByIds(List<String> ids) {
    final result = <Exhibit>[];
    for (final id in ids) {
      final exhibit = getById(id);
      if (exhibit != null) {
        result.add(exhibit);
      }
    }
    return result;
  }

  List<Exhibit> getByGallery(String galleryId) =>
      exhibits.where((e) => e.galleryId == galleryId).toList();
}
