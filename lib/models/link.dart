import 'package:digital_museum/models/enums.dart';
import 'package:digital_museum/models/localized_text.dart';
import 'package:uuid/uuid.dart';

const uuid = Uuid();

class Link {
  final String id;
  final String fromExhibitId;
  final String toExhibitId;
  final LocalizedText reason;
  final Certainty certainty;
  final String referenceId;

  Link({
    required this.fromExhibitId,
    required this.toExhibitId,
    required this.reason,
    required this.certainty,
    required this.referenceId,
  }) : id = uuid.v4();
}
