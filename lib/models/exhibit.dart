import 'package:digital_museum/models/enums.dart';
import 'package:digital_museum/models/localized_text.dart';
import 'package:uuid/uuid.dart';

const uuid = Uuid();

class Exhibit {
  final String id;
  final String galleryId;
  final LocalizedText title;
  final ExhibitType type;
  final LocalizedText summary;
  final LocalizedText body;
  final LocalizedText date;
  final bool isApproximate;
  final String image;
  final String imageCredit;
  final List<String> referenceIds;

  Exhibit({
    required this.galleryId,
    required this.title,
    required this.type,
    required this.summary,
    required this.body,
    required this.date,
    required this.image,
    required this.imageCredit,
    required this.referenceIds,
    this.isApproximate = true,
  }) : id = uuid.v4();
}
