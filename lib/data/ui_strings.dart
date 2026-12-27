import 'package:digital_museum/models/localized_text.dart';

const appName = 'HistoKH';

class UiStrings {
  final LocalizedText appSubtitle;
  final LocalizedText heroTitle;
  final LocalizedText heroSubtitle;
  final LocalizedText galleriesHeader;
  final LocalizedText galleriesSubtitle;
  final LocalizedText viewAllGalleries;
  final LocalizedText exhibits;
  final LocalizedText connections;
  final LocalizedText historicalContext;
  final LocalizedText references;
  final LocalizedText viewAll;
  final LocalizedText exploreConnections;
  final LocalizedText links;
  final LocalizedText neighborLevels;
  final LocalizedText stepsFrom;
  final LocalizedText moreConnections;
  final LocalizedText angkorWat;
  final LocalizedText recommended;
  final LocalizedText featuredExhibit;
  final LocalizedText exploreAngkor;
  final LocalizedText periodLocation;
  final LocalizedText image;
  final LocalizedText about;
  final LocalizedText minutes;
  final LocalizedText category;
  final LocalizedText siteCategory;
  final LocalizedText figureCategory;
  final LocalizedText artifactCategory;
  final LocalizedText traditionCategory;
  
  const UiStrings({
    required this.appSubtitle,
    required this.heroSubtitle,
    required this.heroTitle,
    required this.galleriesHeader,
    required this.galleriesSubtitle,
    required this.viewAllGalleries,
    required this.exhibits,
    required this.connections,
    required this.historicalContext,
    required this.references,
    required this.viewAll,
    required this.exploreConnections,
    required this.links,
    required this.neighborLevels,
    required this.stepsFrom,
    required this.moreConnections,
    required this.periodLocation,
    required this.featuredExhibit,
    required this.angkorWat,
    required this.exploreAngkor,
    required this.recommended,
    required this.image,
    required this.about,
    required this.minutes,
    required this.category,
    required this.siteCategory,
    required this.figureCategory,
    required this.artifactCategory,
    required this.traditionCategory,
  });
}

const uiStrings = UiStrings(
  image: LocalizedText(
    en: 'Image',
    km: 'រូបភាព',
    fr: 'Image',
  ),

  about: LocalizedText(
    en: 'about',
    km: 'ប្រហែល',
    fr: 'environ',
  ),

  minutes: LocalizedText(
    en: 'minutes',
    km: 'នាទី',
    fr: 'minutes',
  ),

  category: LocalizedText(
    en: 'Category',
    km: 'ប្រភេទ',
    fr: 'Catégorie',
  ),

  siteCategory: LocalizedText(
    en: 'Site',
    km: 'ទីតាំង',
    fr: 'Site',
  ),

  figureCategory: LocalizedText(
    en: 'Figure',
    km: 'តួអង្គ',
    fr: 'Personnage',
  ),

  artifactCategory: LocalizedText(
    en: 'Artifact',
    km: 'វត្ថុបុរាណ',
    fr: 'Artefact',
  ),

  traditionCategory: LocalizedText(
    en: 'Tradition',
    km: 'ប្រពៃណី',
    fr: 'Tradition',
  ),

  // Featured badge
  featuredExhibit: LocalizedText(
    en: 'Featured exhibit',
    km: 'ពិព័រណ៍ពិសេស',
    fr: 'Exposition en vedette',
  ),

  // Period + location on the hero card
  periodLocation: LocalizedText(
    en: 'EARLY 12TH CENTURY · SIEM REAP',
    km: 'ដើមសតវត្សទី១២ · សៀមរាប',
    fr: 'DÉBUT DU XIIᵉ SIÈCLE · SIEM REAP',
  ),

  // Hero title
  angkorWat: LocalizedText(
    en: 'Angkor Wat',
    km: 'អង្គរវត្ត',
    fr: 'Angkor Wat',
  ),

  // CTA button
  exploreAngkor: LocalizedText(
    en: 'Explore Galleries',
    km: 'ស្វែងរកតាមសម័យកាល',
    fr: 'Explorer Galeries',
  ),

  // Section header
  recommended: LocalizedText(
    en: 'Recommended',
    km: 'ណែនាំ',
    fr: 'Recommandé',
  ),

  appSubtitle: LocalizedText(
    en: 'Discover Khmer Heritage',
    km: 'ស្វែងយល់បេតិកភណ្ឌខ្មែរ',
    fr: 'Découvrir le Patrimoine Khmer',
  ),

  heroTitle: LocalizedText(
    en: 'Discover Cambodia\'s heritage',
    km: 'ស្វែងយល់បេតិកភណ្ឌកម្ពុជា',
    fr: 'Découvrez le patrimoine du Cambodge',
  ),	

  heroSubtitle: LocalizedText(
    en: 'Temples, kings and living heritage',
    km: 'ប្រាសាទ, ព្រះរាជា និងបេតិកភណ្ឌ',
    fr: 'Temples, rois et patrimoine vivant',
  ),		
 
  galleriesHeader: LocalizedText(
    en: 'Galleries',
    km: 'វិចិត្រសាល',
    fr: 'Galeries',
  ),

  galleriesSubtitle: LocalizedText(
    en: 'Explore curated collections',
    km: 'ស្វែងរករៀបចំការប្រមូលផ្តុំ',
    fr: 'Explorer les collections',
  ),

  viewAllGalleries: LocalizedText(
    en: 'View all galleries',
    km: 'មើលវិចិត្រសាលទាំងអស់',
    fr: 'Voir toutes les galeries',
  ),

  exhibits: LocalizedText(
    en: 'Exhibits',
    km: 'វត្ថុតាំង',
    fr: 'Expositions',
  ),

  connections: LocalizedText(
    en: 'Connections',
    km: 'ទំនាក់ទំនង',
    fr: 'Connexions',
  ),

  historicalContext: LocalizedText(
    en: 'Historical Context',
    km: 'បរិបទប្រវត្តិសាស្ត្រ',
    fr: 'Contexte Historique',
  ),

  references: LocalizedText(
    en: 'References',
    km: 'ឯកសារយោង',
    fr: 'Références',
  ),

  viewAll: LocalizedText(
    en: 'View all',
    km: 'មើលទាំងអស់',
    fr: 'Voir tout',
  ),

  exploreConnections: LocalizedText(
    en: 'Explore connections',
    km: 'ស្វែងរកទំនាក់ទំនង',
    fr: 'Explorer les connexions',
  ),

  links: LocalizedText(
    en: 'links',
    km: 'តំណ',
    fr: 'liens',
  ),

  neighborLevels: LocalizedText(
    en: 'Neighbor levels',
    km: 'កម្រិតអ្នកជិតខាង',
    fr: 'Niveaux voisins',
  ),

  stepsFrom: LocalizedText(
    en: 'Steps from',
    km: 'ជំហានពី',
    fr: 'Étapes depuis',
  ),

  moreConnections: LocalizedText(
    en: 'More connections',
    km: 'ទំនាក់ទំនងបន្ថែម',
    fr: 'Plus de connexions',
  ),
);
