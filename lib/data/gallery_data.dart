import 'package:digital_museum/models/gallery.dart';
import 'package:digital_museum/models/localized_text.dart';

final galleryFunan = Gallery(
  name: LocalizedText(en: 'Funan', km: 'នគរហ្វូណន', fr: 'Funan'),
  period: LocalizedText(
    en: '1st–6th century CE',
    km: 'សតវត្សទី ១–៦ នៃគ.ស.',
    fr: 'Ier–VIe siècle apr. J.-C.',
  ),
);

final galleryChenla = Gallery(
  name: LocalizedText(en: 'Chenla', km: 'នគរចេនឡា', fr: 'Chenla'),
  period: LocalizedText(
    en: '6th–9th century CE',
    km: 'សតវត្សទី ៦–៩ នៃគ.ស.',
    fr: 'VIe–IXe siècle apr. J.-C.',
  ),
);

final galleryAngkor = Gallery(
  name: LocalizedText(en: 'Angkor Empire', km: 'អាណាចក្រអង្គរ', fr: 'Empire Angkor'),
  period: LocalizedText(
    en: '9th–15th century CE',
    km: 'សតវត្សទី ៩–១៥ នៃគ.ស.',
    fr: 'IXe–XVe siècle apr. J.-C.',
  ),
);
