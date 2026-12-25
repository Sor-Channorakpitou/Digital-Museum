import 'package:digital_museum/models/localized_text.dart';

class UiStrings {
  final LocalizedText appSubtitle;
  final LocalizedText heroTitle;
  final LocalizedText heroSubtitle;
  final LocalizedText galleriesHeader;
  final LocalizedText galleriesSubtitle;
  final LocalizedText viewAllGalleries;
  final LocalizedText exhibits;
  final LocalizedText back;
  final LocalizedText evidence;
  final LocalizedText connections;
  final LocalizedText historicalContext;
  final LocalizedText references;
  final LocalizedText templeCategory;
  final LocalizedText viewAll;
  final LocalizedText seeEvidence;
  final LocalizedText exploreConnections;
  final LocalizedText angkorWat; 
  final LocalizedText bayonPeriod;
  final LocalizedText recommended;
  final LocalizedText featuredExhibit; 
  final LocalizedText exploreAngkor; 
  final LocalizedText bayonAngkorThom;
  final LocalizedText angkorWaterSystems;
  final LocalizedText periodLocation;
  final LocalizedText waterSystemsPeriod;
  
  const UiStrings({
    required this.appSubtitle,
    required this.heroSubtitle,
    required this.heroTitle,
    required this.galleriesHeader,
    required this.galleriesSubtitle,
    required this.viewAllGalleries,
    required this.exhibits,
    required this.back,
    required this.evidence,
    required this.connections,
    required this.historicalContext,
    required this.references,
    required this.templeCategory,
    required this.viewAll,
    required this.seeEvidence,
    required this.exploreConnections,
    required this.periodLocation, 
    required this.featuredExhibit, 
    required this.angkorWat,
    required this.angkorWaterSystems,
    required this.bayonAngkorThom,
    required this.bayonPeriod,
    required this.exploreAngkor,
    required this.recommended, 
    required this.waterSystemsPeriod,
  });
}

const uiStrings = UiStrings(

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

  // Card 1 title
  bayonAngkorThom: LocalizedText(
    en: 'Bayon & Angkor Thom',
    km: 'បាយ័ន និងអង្គរធំ',
    fr: 'Bayon & Angkor Thom',
  ),

  // Card 1 period
  bayonPeriod: LocalizedText(
    en: 'Late 12th – early 13th c.',
    km: 'ចុងសតវត្សទី១២ – ដើមសតវត្សទី១៣',
    fr: 'Fin XIIᵉ – début XIIIᵉ s.',
  ),

  // Card 2 title
  angkorWaterSystems: LocalizedText(
    en: "Angkor’s water systems",
    km: 'ប្រព័ន្ធទឹកអង្គរ',
    fr: 'Les systèmes hydrauliques d’Angkor',
  ),

  // Card 2 period
  waterSystemsPeriod: LocalizedText(
    en: 'c. 11th century',
    km: 'ប្រហែលសតវត្សទី១១',
    fr: 'vers le XIᵉ siècle',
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

  back: LocalizedText(
    en: 'Back',
    km: 'ត្រឡប់',
    fr: 'Retour',
  ),

  evidence: LocalizedText(
    en: 'Evidence',
    km: 'ភស្តុតាង',
    fr: 'Preuves',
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

  templeCategory: LocalizedText(
    en: 'Temple',
    km: 'ប្រាសាទ',
    fr: 'Temple',
  ),

  viewAll: LocalizedText(
    en: 'View all',
    km: 'មើលទាំងអស់',
    fr: 'Voir tout',
  ),

  seeEvidence: LocalizedText(
    en: 'See evidence',
    km: 'មើលភស្តុតាង',
    fr: 'Voir les preuves',
  ),

  exploreConnections: LocalizedText(
    en: 'Explore connections',
    km: 'ស្វែងរកទំនាក់ទំនង',
    fr: 'Explorer les connexions',
  ),
  
);
