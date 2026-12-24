import 'package:digital_museum/data/gallery_data.dart';
import 'package:digital_museum/data/reference_data.dart';
import 'package:digital_museum/models/enums.dart';
import 'package:digital_museum/models/exhibit.dart';
import 'package:digital_museum/models/localized_text.dart';

// — Funan —

final exhibitOcEo = Exhibit(
  galleryId: galleryFunan.id,
  type: ExhibitType.site,
  title: LocalizedText(
    en: 'Oc Eo Trading Port',
    km: 'កំពង់ផែពាណិជ្ជកម្មអូកែអូ',
    fr: 'Port commercial d\'Oc Eo',
  ),
  summary: LocalizedText(
    en: 'A major international port of the Funan kingdom.',
    km: 'កំពង់ផែអន្តរជាតិសំខាន់នៃអាណាចក្រហ្វូណន។',
    fr: 'Un port international majeur du royaume de Funan.',
  ),
  body: LocalizedText(
    en: 'Oc Eo was a bustling port on the Gulf of Thailand connecting '
        'Funan to India, Rome, and China. Archaeologists have uncovered '
        'Roman coins, Indian seals, and Chinese bronze mirrors at the site.',
    km: 'អូកែអូជាកំពង់ផែមមាញឹកនៅលើឈូងសមុទ្រថៃ ភ្ជាប់ហ្វូណនទៅឥណ្ឌា '
        'រ៉ូម និងចិន។ អ្នកបុរាណវិទ្យាបានរកឃើញប្រាក់កាស់រ៉ូម '
        'ត្រានឹងឥណ្ឌា និងកញ្ចក់សំរឹទ្ធិចិននៅទីនោះ។',
    fr: 'Oc Eo était un port animé sur le golfe de Thaïlande reliant '
        'le Funan à l\'Inde, Rome et la Chine. Des archéologues y ont '
        'découvert des pièces romaines, des sceaux indiens et des miroirs en bronze chinois.',
  ),
  date: LocalizedText(
    en: '1st–6th century CE',
    km: 'សតវត្សទី ១–៦ នៃគ.ស.',
    fr: 'Ier–VIe siècle apr. J.-C.',
  ),
  isApproximate: true,
  image: 'assets/images/oc_eo.jpg',
  imageCredit: 'Wikimedia Commons',
  referenceIds: [refCoedes.id, refWheatley.id],
);

final exhibitAngkorBorei = Exhibit(
  galleryId: galleryFunan.id,
  type: ExhibitType.site,
  title: LocalizedText(
    en: 'Angkor Borei',
    km: 'អង្គរបុរី',
    fr: 'Angkor Borei',
  ),
  summary: LocalizedText(
    en: 'An ancient walled city and early capital of Funan.',
    km: 'ទីក្រុងជុំវិញជញ្ជាំងបុរាណ និងរាជធានីដំបូងនៃហ្វូណន។',
    fr: 'Une ancienne ville fortifiée et première capitale du Funan.',
  ),
  body: LocalizedText(
    en: 'Angkor Borei served as one of the earliest urban centres in Southeast Asia. '
        'Excavations have revealed brick temples, canals, and evidence of long-distance trade.',
    km: 'អង្គរបុរីបានដើរតួជាមជ្ឈមណ្ឌលទីក្រុងដំបូងបំផុតមួយនៅអាស៊ីអាគ្នេយ៍។ '
        'ការជីករករបស់បានបង្ហាញអំពីប្រាសាទឥដ្ឋ ប្រឡាយ និងភស្តុតាងនៃពាណិជ្ជកម្មចម្ងាយ។',
    fr: 'Angkor Borei a servi de l\'un des premiers centres urbains en Asie du Sud-Est. '
        'Les fouilles ont révélé des temples en briques, des canaux et des preuves de commerce à longue distance.',
  ),
  date: LocalizedText(
    en: '4th–6th century CE',
    km: 'សតវត្សទី ៤–៦ នៃគ.ស.',
    fr: 'IVe–VIe siècle apr. J.-C.',
  ),
  isApproximate: true,
  image: 'assets/images/angkor_borei.jpg',
  imageCredit: 'Wikimedia Commons',
  referenceIds: [refCoedes.id],
);

final exhibitWatPhu = Exhibit(
  galleryId: galleryFunan.id,
  type: ExhibitType.site,
  title: LocalizedText(
    en: 'Wat Phu',
    km: 'វត្តភូ',
    fr: 'Vat Phou',
  ),
  summary: LocalizedText(
    en: 'A pre-Angkorian Hindu temple complex in present-day Laos.',
    km: 'ស្មុគស្មាញប្រាសាទហិណ្ឌូមុនអង្គរនៅឡាវសព្វថ្ងៃ។',
    fr: 'Un complexe de temples hindous pré-angkoriens dans l\'actuel Laos.',
  ),
  body: LocalizedText(
    en: 'Wat Phu was built on a sacred mountain and dedicated to Shiva. '
        'It predates Angkor Wat and shows the early spread of Indian religious influence across the region.',
    km: 'វត្តភូត្រូវបានសាងសង់នៅលើភ្នំបរិសុទ្ធ ហើយថ្វាយដល់ព្រះសិវៈ។ '
        'វាមុនអង្គរវត្ត ហើយបង្ហាញពីការរីករាលដាលដំបូងនៃឥទ្ធិពលសាសនាឥណ្ឌានៅតំបន់នេះ។',
    fr: 'Vat Phou a été construit sur une montagne sacrée et dédié à Shiva. '
        'Il est antérieur à Angkor Vat et montre la diffusion précoce de l\'influence religieuse indienne dans la région.',
  ),
  date: LocalizedText(
    en: '5th–6th century CE',
    km: 'សតវត្សទី ៥–៦ នៃគ.ស.',
    fr: 'Ve–VIe siècle apr. J.-C.',
  ),
  isApproximate: true,
  image: 'assets/images/wat_phu.jpg',
  imageCredit: 'Wikimedia Commons',
  referenceIds: [refCoedes.id],
);

// — Chenla —

final exhibitJayavarmanI = Exhibit(
  galleryId: galleryChenla.id,
  type: ExhibitType.figure,
  title: LocalizedText(
    en: 'Jayavarman I',
    km: 'ព្រះបាទជ័យវរ្ម័នទី១',
    fr: 'Jayavarman Ier',
  ),
  summary: LocalizedText(
    en: 'King who unified much of mainland Southeast Asia under Chenla.',
    km: 'ស្តេចដែលបានបង្រួបបង្រួមអាស៊ីអាគ្នេយ៍ដីគោក ក្រោមអាណាចក្រចេនឡា។',
    fr: 'Roi qui unifia une grande partie de l\'Asie du Sud-Est continentale sous Chenla.',
  ),
  body: LocalizedText(
    en: 'Jayavarman I ruled from roughly 657 to 681 CE, extending Chenla\'s territory '
        'and consolidating Hindu-Buddhist court culture. His reign is documented '
        'through Sanskrit inscriptions found across Cambodia.',
    km: 'ព្រះបាទជ័យវរ្ម័នទី១ ដឹកនាំពីប្រហែលឆ្នាំ ៦៥៧ ដល់ ៦៨១ នៃគ.ស. '
        'ដោយពង្រីកទឹកដីចេនឡា និងបង្រឹងវប្បធម៌ព្រះបរមរាជវាំងហិណ្ឌូ-ព្រះពុទ្ធ។ '
        'រជ្ជកាលរបស់ព្រះអង្គត្រូវបានកត់ត្រាតាមរយៈសិលាចារឹកសំស្ក្រឹត។',
    fr: 'Jayavarman Ier régna de 657 à 681 apr. J.-C. environ, étendant le territoire '
        'de Chenla et consolidant la culture de cour hindou-bouddhiste. Son règne est '
        'documenté par des inscriptions en sanskrit trouvées à travers le Cambodge.',
  ),
  date: LocalizedText(
    en: '657–681 CE',
    km: 'ឆ្នាំ ៦៥៧–៦៨១ នៃគ.ស.',
    fr: '657–681 apr. J.-C.',
  ),
  isApproximate: false,
  image: 'assets/images/sambor_prei_kuk.jpg',
  imageCredit: 'National Museum of Cambodia',
  referenceIds: [refCoedes.id],
);

final exhibitSamborPreiKuk = Exhibit(
  galleryId: galleryChenla.id,
  type: ExhibitType.site,
  title: LocalizedText(
    en: 'Sambor Prei Kuk',
    km: 'សំបូរព្រៃគុក',
    fr: 'Sambor Prei Kuk',
  ),
  summary: LocalizedText(
    en: 'The largest pre-Angkorian temple complex in Cambodia.',
    km: 'ស្មុគស្មាញប្រាសាទមុនអង្គរធំបំផុតនៅកម្ពុជា។',
    fr: 'Le plus grand complexe de temples pré-angkoriens au Cambodge.',
  ),
  body: LocalizedText(
    en: 'Sambor Prei Kuk was the capital of Chenla under King Isanavarman I. '
        'Its towers represent an architectural bridge between Funan and Angkor styles.',
    km: 'សំបូរព្រៃគុកជារាជធានីនៃចេនឡាក្រោមព្រះបាទឥសានវរ្ម័នទី១។ '
        'កោងប្រាសាទតំណាងឱ្យស្ពានស្ថាបត្យកម្មរវាងរចនាបថហ្វូណន និងអង្គរ។',
    fr: 'Sambor Prei Kuk était la capitale de Chenla sous le roi Isanavarman Ier. '
        'Ses tours représentent un pont architectural entre les styles Funan et Angkor.',
  ),
  date: LocalizedText(
    en: 'Early 7th century CE',
    km: 'ដើមសតវត្សទី ៧ នៃគ.ស.',
    fr: 'Début du VIIe siècle apr. J.-C.',
  ),
  isApproximate: true,
  image: 'assets/images/sambor_prei_kuk.jpg',
  imageCredit: 'UNESCO',
  referenceIds: [refCoedes.id, refWheatley.id],
);

// — Angkor —

final exhibitAngkorWat = Exhibit(
  galleryId: galleryAngkor.id,
  type: ExhibitType.site,
  title: LocalizedText(
    en: 'Angkor Wat',
    km: 'អង្គរវត្ត',
    fr: 'Angkor Vat',
  ),
  summary: LocalizedText(
    en: 'The largest religious monument in the world.',
    km: 'វត្តបុរាណដ៏ធំបំផុតនៅលើពិភពលោក។',
    fr: 'Le plus grand monument religieux du monde.',
  ),
  body: LocalizedText(
    en: 'Built by Suryavarman II in the early 12th century as a Hindu temple '
        'dedicated to Vishnu, Angkor Wat later became a Buddhist site. '
        'Its five towers represent Mount Meru, home of the gods.',
    km: 'សាងសង់ដោយព្រះបាទសូរ្យវរ្ម័នទី២ នៅដើមសតវត្សទី ១២ ជាប្រាសាទហិណ្ឌូ '
        'ថ្វាយដល់ព្រះវិស្ណុ បន្ទាប់មកអង្គរវត្តបានក្លាយជាទីសំណាក់ព្រះពុទ្ធសាសនា។ '
        'កោងប្រាំរបស់វាតំណាងឱ្យភ្នំព្រះសុមេរុ ជាទីគង់នៃទេវតា។',
    fr: 'Construit par Suryavarman II au début du XIIe siècle comme temple hindou '
        'dédié à Vishnu, Angkor Vat est devenu par la suite un site bouddhiste. '
        'Ses cinq tours représentent le mont Meru, demeure des dieux.',
  ),
  date: LocalizedText(
    en: 'Early 12th century CE',
    km: 'ដើមសតវត្សទី ១២ នៃគ.ស.',
    fr: 'Début du XIIe siècle apr. J.-C.',
  ),
  isApproximate: true,
  image: 'assets/images/angkor_wat.jpg',
  imageCredit: 'Wikimedia Commons',
  referenceIds: [refCoedes.id, refFreeman.id, refCoe.id],
);

final exhibitBayon = Exhibit(
  galleryId: galleryAngkor.id,
  type: ExhibitType.site,
  title: LocalizedText(
    en: 'Bayon',
    km: 'ប្រាសាទបាយ័ន',
    fr: 'Bayon',
  ),
  summary: LocalizedText(
    en: 'Temple of many faces, built by Jayavarman VII.',
    km: 'ប្រាសាទមានមុខច្រើន សាងសង់ដោយព្រះបាទជ័យវរ្ម័នទី៧។',
    fr: 'Temple aux nombreux visages, construit par Jayavarman VII.',
  ),
  body: LocalizedText(
    en: 'The Bayon is known for its 216 giant stone faces. Built as a Buddhist temple '
        'by Jayavarman VII, it sits at the centre of Angkor Thom.',
    km: 'ប្រាសាទបាយ័នល្បីល្បាញដោយមុខថ្មយក្សចំនួន ២១៦។ '
        'សាងសង់ជាប្រាសាទព្រះពុទ្ធសាសនាដោយព្រះបាទជ័យវរ្ម័នទី៧ '
        'វាស្ថិតនៅកណ្តាលអង្គរធំ។',
    fr: 'Le Bayon est connu pour ses 216 visages géants en pierre. Construit comme '
        'temple bouddhiste par Jayavarman VII, il se trouve au centre d\'Angkor Thom.',
  ),
  date: LocalizedText(
    en: 'Late 12th – early 13th century CE',
    km: 'ចុងសតវត្សទី ១២ – ដើមសតវត្សទី ១៣ នៃគ.ស.',
    fr: 'Fin du XIIe – début du XIIIe siècle apr. J.-C.',
  ),
  isApproximate: true,
  image: 'assets/images/bayon.jpg',
  imageCredit: 'Wikimedia Commons',
  referenceIds: [refCoe.id, refFreeman.id],
);

final exhibitJayavarmanVII = Exhibit(
  galleryId: galleryAngkor.id,
  type: ExhibitType.figure,
  title: LocalizedText(
    en: 'Jayavarman VII',
    km: 'ព្រះបាទជ័យវរ្ម័នទី៧',
    fr: 'Jayavarman VII',
  ),
  summary: LocalizedText(
    en: 'The greatest king of the Angkor Empire.',
    km: 'ស្តេចដ៏ឧត្តុងឧត្តមមានបំផុតនៃអាណាចក្រអង្គរ។',
    fr: 'Le plus grand roi de l\'Empire Angkor.',
  ),
  body: LocalizedText(
    en: 'Jayavarman VII expanded the Khmer Empire to its greatest extent, '
        'built Angkor Thom, the Bayon, and hundreds of hospitals and rest houses across the kingdom.',
    km: 'ព្រះបាទជ័យវរ្ម័នទី៧ ពង្រីកអាណាចក្រខ្មែររហូតដល់ខ្នាតធំបំផុត '
        'សាងសង់អង្គរធំ ប្រាសាទបាយ័ន និងមន្ទីរពេទ្យ និងផ្ទះសម្រាករាប់រយ។',
    fr: 'Jayavarman VII a étendu l\'Empire khmer à son apogée, construit '
        'Angkor Thom, le Bayon, et des centaines d\'hôpitaux et de maisons de repos.',
  ),
  date: LocalizedText(
    en: '1181–1218 CE',
    km: 'ឆ្នាំ ១១៨១–១២១៨ នៃគ.ស.',
    fr: '1181–1218 apr. J.-C.',
  ),
  isApproximate: false,
  image: 'assets/images/jayavarman_vii.jpg',
  imageCredit: 'National Museum of Cambodia',
  referenceIds: [refCoe.id],
);

final exhibitTaProhm = Exhibit(
  galleryId: galleryAngkor.id,
  type: ExhibitType.site,
  title: LocalizedText(
    en: 'Ta Prohm',
    km: 'ប្រាសាទតាព្រហ្ម',
    fr: 'Ta Prohm',
  ),
  summary: LocalizedText(
    en: 'A jungle temple left partially unrestored.',
    km: 'ប្រាសាទព្រៃដែលត្រូវបានទុកចោលមិនទាន់ជួសជុលទាំងស្រុង។',
    fr: 'Un temple de la jungle laissé partiellement non restauré.',
  ),
  body: LocalizedText(
    en: 'Ta Prohm was built by Jayavarman VII as a Buddhist monastery. '
        'It is famous for the giant tree roots that have grown over its walls.',
    km: 'ប្រាសាទតាព្រហ្មត្រូវបានសាងសង់ដោយព្រះបាទជ័យវរ្ម័នទី៧ ជាវត្តព្រះពុទ្ធ។ '
        'វាល្បីល្បាញដោយឫសសំបកឈើដ៏ធំដែលបានលូតលាស់នៅលើជញ្ជាំង។',
    fr: 'Ta Prohm a été construit par Jayavarman VII comme monastère bouddhiste. '
        'Il est célèbre pour les racines d\'arbres géantes qui ont poussé sur ses murs.',
  ),
  date: LocalizedText(
    en: 'Late 12th century CE',
    km: 'ចុងសតវត្សទី ១២ នៃគ.ស.',
    fr: 'Fin du XIIe siècle apr. J.-C.',
  ),
  isApproximate: true,
  image: 'assets/images/ta_prohm.jpg',
  imageCredit: 'Wikimedia Commons',
  referenceIds: [refFreeman.id],
);

final exhibitBanteaySrei = Exhibit(
  galleryId: galleryAngkor.id,
  type: ExhibitType.site,
  title: LocalizedText(
    en: 'Banteay Srei',
    km: 'បន្ទាយស្រី',
    fr: 'Banteay Srei',
  ),
  summary: LocalizedText(
    en: 'A 10th-century temple known for its intricate pink sandstone carvings.',
    km: 'ប្រាសាទសតវត្សទី ១០ ល្បីល្បាញដោយចម្លាក់ថ្មបាយក្រៀមមានភាពច្រឡំ។',
    fr: 'Un temple du Xe siècle connu pour ses sculptures complexes en grès rose.',
  ),
  body: LocalizedText(
    en: 'Banteay Srei is dedicated to Shiva and features some of the finest '
        'stone carvings in Khmer art. Its small scale makes the detail even more striking.',
    km: 'បន្ទាយស្រីថ្វាយដល់ព្រះសិវៈ និងមានចម្លាក់ថ្មល្អបំផុតមួយចំនួននៅក្នុងសិល្បៈខ្មែរ។ '
        'ទំហំតូចរបស់វាធ្វើឱ្យព័ត៌មានលម្អិតកាន់តែគួរឱ្យចាប់អារម្មណ៍។',
    fr: 'Banteay Srei est dédié à Shiva et présente certaines des plus belles '
        'sculptures sur pierre de l\'art khmer. Sa petite taille rend les détails encore plus frappants.',
  ),
  date: LocalizedText(
    en: '967 CE',
    km: 'ឆ្នាំ ៩៦៧ នៃគ.ស.',
    fr: '967 apr. J.-C.',
  ),
  isApproximate: false,
  image: 'assets/images/banteay_srei.jpg',
  imageCredit: 'Wikimedia Commons',
  referenceIds: [refFreeman.id, refCoe.id],
);
