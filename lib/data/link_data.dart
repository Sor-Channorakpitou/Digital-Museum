import 'package:digital_museum/data/exhibit_data.dart';
import 'package:digital_museum/data/reference_data.dart';
import 'package:digital_museum/models/enums.dart';
import 'package:digital_museum/models/link.dart';
import 'package:digital_museum/models/localized_text.dart';

final linkOcEoToAngkorWat = Link(
  fromExhibitId: exhibitOcEo.id,
  toExhibitId: exhibitAngkorWat.id,
  reason: LocalizedText(
    en: 'Both sites reflect the continuity of Indian cultural influence across Khmer history.',
    km: 'ទីតាំងទាំងពីរបង្ហាញពីឥទ្ធិពលវប្បធម៌ឥណ្ឌាបន្តតាមប្រវត្តិសាស្ត្រខ្មែរ។',
    fr: 'Les deux sites reflètent la continuité de l\'influence culturelle indienne à travers l\'histoire khmère.',
  ),
  certainty: Certainty.confirmed,
  referenceId: refCoedes.id,
);

final linkAngkorBoreiToSamborPreiKuk = Link(
  fromExhibitId: exhibitAngkorBorei.id,
  toExhibitId: exhibitSamborPreiKuk.id,
  reason: LocalizedText(
    en: 'Angkor Borei and Sambor Prei Kuk both served as early capitals, showing the evolution of Khmer urban planning.',
    km: 'អង្គរបុរី និងសំបូរព្រៃគុកទាំងពីរបម្រើជារាជធានីដំបូង បង្ហាញពីការវិវត្តន៍នៃការរៀបចំទីក្រុងខ្មែរ។',
    fr: 'Angkor Borei et Sambor Prei Kuk ont tous deux servi de premières capitales, montrant l\'évolution de l\'urbanisme khmer.',
  ),
  certainty: Certainty.confirmed,
  referenceId: refCoedes.id,
);

final linkJayavarmanIToAngkorWat = Link(
  fromExhibitId: exhibitJayavarmanI.id,
  toExhibitId: exhibitAngkorWat.id,
  reason: LocalizedText(
    en: 'Jayavarman I\'s consolidation of Chenla laid the political foundations for the Angkor Empire.',
    km: 'ការបង្រឹងរបស់ព្រះបាទជ័យវរ្ម័នទី១ នៃចេនឡាបានដាក់គ្រឹះនយោបាយសម្រាប់អាណាចក្រអង្គរ។',
    fr: 'La consolidation de Chenla par Jayavarman Ier a posé les fondations politiques de l\'Empire Angkor.',
  ),
  certainty: Certainty.theory,
  referenceId: refCoedes.id,
);

final linkSamborPreiKukToAngkorWat = Link(
  fromExhibitId: exhibitSamborPreiKuk.id,
  toExhibitId: exhibitAngkorWat.id,
  reason: LocalizedText(
    en: 'Sambor Prei Kuk\'s tower design directly influenced Angkor-period architecture.',
    km: 'រចនាបថកោងប្រាសាទសំបូរព្រៃគុកបានប៉ះពាល់ដោយផ្ទាល់ដល់ស្ថាបត្យកម្មសម័យអង្គរ។',
    fr: 'La conception des tours de Sambor Prei Kuk a directement influencé l\'architecture de la période angkorienne.',
  ),
  certainty: Certainty.confirmed,
  referenceId: refFreeman.id,
);

final linkAngkorWatToBayon = Link(
  fromExhibitId: exhibitAngkorWat.id,
  toExhibitId: exhibitBayon.id,
  reason: LocalizedText(
    en: 'Bayon was built about a century after Angkor Wat, shifting from Hindu to Buddhist dedication.',
    km: 'ប្រាសាទបាយ័នត្រូវបានសាងសង់ប្រហែលមួយសតវត្សក្រោយអង្គរវត្ត ដោយផ្លាស់ប្តូរពីហិណ្ឌូទៅព្រះពុទ្ធ។',
    fr: 'Le Bayon a été construit environ un siècle après Angkor Vat, passant d\'une dédicace hindoue à bouddhiste.',
  ),
  certainty: Certainty.confirmed,
  referenceId: refCoe.id,
);

final linkJayavarmanVIIToBayon = Link(
  fromExhibitId: exhibitJayavarmanVII.id,
  toExhibitId: exhibitBayon.id,
  reason: LocalizedText(
    en: 'Jayavarman VII commissioned the Bayon as the state temple of his new capital Angkor Thom.',
    km: 'ព្រះបាទជ័យវរ្ម័នទី៧ បានបញ្ជាឱ្យសាងប្រាសាទបាយ័នជាប្រាសាទរដ្ឋនៃរាជធានីថ្មីអង្គរធំ។',
    fr: 'Jayavarman VII a commandé le Bayon comme temple d\'État de sa nouvelle capitale Angkor Thom.',
  ),
  certainty: Certainty.confirmed,
  referenceId: refCoe.id,
);

final linkJayavarmanVIIToTaProhm = Link(
  fromExhibitId: exhibitJayavarmanVII.id,
  toExhibitId: exhibitTaProhm.id,
  reason: LocalizedText(
    en: 'Ta Prohm was built by Jayavarman VII and dedicated to his mother.',
    km: 'ប្រាសាទតាព្រហ្មត្រូវបានសាងសង់ដោយព្រះបាទជ័យវរ្ម័នទី៧ ហើយថ្វាយដល់ព្រះម្តាយរបស់ព្រះអង្គ។',
    fr: 'Ta Prohm a été construit par Jayavarman VII et dédié à sa mère.',
  ),
  certainty: Certainty.confirmed,
  referenceId: refFreeman.id,
);

final linkWatPhuToAngkorWat = Link(
  fromExhibitId: exhibitWatPhu.id,
  toExhibitId: exhibitAngkorWat.id,
  reason: LocalizedText(
    en: 'Wat Phu established the mountain-temple concept that Angkor Wat later perfected.',
    km: 'វត្តភូបានបង្កើតគំនិតប្រាសាទភ្នំដែលអង្គរវត្តបានធ្វើឱ្យល្អឥតខ្ចោះក្រោយមក។',
    fr: 'Vat Phou a établi le concept du temple-montagne qu\'Angkor Vat a ensuite perfectionné.',
  ),
  certainty: Certainty.theory,
  referenceId: refCoedes.id,
);

final linkBanteaySreiToAngkorWat = Link(
  fromExhibitId: exhibitBanteaySrei.id,
  toExhibitId: exhibitAngkorWat.id,
  reason: LocalizedText(
    en: 'Banteay Srei\'s decorative carving style prefigures the bas-reliefs of Angkor Wat.',
    km: 'រចនាបថចម្លាក់តុបតែងនៃបន្ទាយស្រីបានព្យាករណ៍ពីចម្លាក់ទាបនៃអង្គរវត្ត។',
    fr: 'Le style de sculpture décorative de Banteay Srei préfigure les bas-reliefs d\'Angkor Vat.',
  ),
  certainty: Certainty.theory,
  referenceId: refFreeman.id,
);

final linkTaProhmToBayon = Link(
  fromExhibitId: exhibitTaProhm.id,
  toExhibitId: exhibitBayon.id,
  reason: LocalizedText(
    en: 'Both Ta Prohm and Bayon were commissioned by Jayavarman VII as Buddhist monuments.',
    km: 'ទាំងប្រាសាទតាព្រហ្ម និងប្រាសាទបាយ័នត្រូវបានបញ្ជាសាងដោយព្រះបាទជ័យវរ្ម័នទី៧ ជាសំណង់ព្រះពុទ្ធ។',
    fr: 'Ta Prohm et le Bayon ont tous deux été commandés par Jayavarman VII comme monuments bouddhistes.',
  ),
  certainty: Certainty.confirmed,
  referenceId: refCoe.id,
);
