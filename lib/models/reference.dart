import 'package:digital_museum/models/enums.dart';
import 'package:uuid/uuid.dart';

const uuid = Uuid();

class Reference {
  final String id;
  final ReferenceType type;
  final String title;
  final String author;
  final int year;
  final String source;

  Reference({
    required this.title,
    required this.type,
    required this.author,
    required this.year,
    required this.source,
  }) : id = uuid.v4();
}
