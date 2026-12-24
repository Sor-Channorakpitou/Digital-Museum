import 'package:digital_museum/models/localized_text.dart';
import 'package:uuid/uuid.dart';

const uuid = Uuid();

class Gallery {
  final String id;
  final LocalizedText name;
  final LocalizedText period;

  Gallery({required this.name, required this.period}) : id = uuid.v4();
}
