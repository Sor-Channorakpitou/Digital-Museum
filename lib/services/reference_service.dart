import 'package:digital_museum/data/reference_data.dart';
import 'package:digital_museum/models/reference.dart';

class ReferenceService {
  final List<Reference> references = [refCoedes, refWheatley, refFreeman, refCoe];

  List<Reference> getByIds(List<String> ids) =>
      references.where((r) => ids.contains(r.id)).toList();
}
