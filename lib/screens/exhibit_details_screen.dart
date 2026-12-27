import 'package:digital_museum/data/ui_strings.dart';
import 'package:digital_museum/main.dart';
import 'package:digital_museum/models/enums.dart';
import 'package:digital_museum/models/exhibit.dart';
import 'package:digital_museum/screens/connection_map_screen.dart';
import 'package:digital_museum/services/gallery_service.dart';
import 'package:digital_museum/services/link_service.dart';
import 'package:digital_museum/services/reference_service.dart';
import 'package:digital_museum/theme/app_theme.dart';
import 'package:digital_museum/widgets/button_next.dart';
import 'package:digital_museum/widgets/detail_info_card.dart';
import 'package:digital_museum/widgets/language_button.dart';
import 'package:flutter/material.dart';

class ExhibitDetailsScreen extends StatelessWidget {
  final Exhibit exhibit;
  final LinkService linkService;

  const ExhibitDetailsScreen({super.key, required this.exhibit, required this.linkService});

  @override
  Widget build(BuildContext context) {
    final gallery = GalleryService().getById(exhibit.galleryId);
    final references = ReferenceService().getByIds(exhibit.referenceIds);

    final String typeLabel;
    switch (exhibit.type) {
      case ExhibitType.site:
        typeLabel = uiStrings.siteCategory.get(appState.language);
        break;
      case ExhibitType.figure:
        typeLabel = uiStrings.figureCategory.get(appState.language);
        break;
      case ExhibitType.artifact:
        typeLabel = uiStrings.artifactCategory.get(appState.language);
        break;
      case ExhibitType.tradition:
        typeLabel = uiStrings.traditionCategory.get(appState.language);
        break;
    }

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Image.asset(
                  exhibit.image,
                  fit: BoxFit.fill,
                  width: double.infinity,
                  height: 400,
                ),
                Positioned(
                  top: 20,
                  left: 20,
                  child: BackButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(
                        AppColors.background,
                      ),
                      shape: WidgetStatePropertyAll(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(50),
                          side: BorderSide(color: AppColors.border),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                spacing: 24,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        exhibit.title.get(appState.language),
                        style: Theme.of(context).textTheme.headlineLarge,
                      ),
                      LanguageButton(
                        currentLanguage: appState.currentLanguage,
                        onLanguageChanged: (language) =>
                            appState.setLanguage(language),
                      ),
                    ],
                  ),

                  Column(
                    spacing: 8,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        exhibit.date.get(appState.language),
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(color: AppColors.accent),
                      ),
                      if (gallery != null)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(color: AppColors.border),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            gallery.name.get(appState.language),
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: AppColors.secondaryText),
                          ),
                        ),
                    ],
                  ),
                  Text(
                    exhibit.summary.get(appState.language),
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),

                  DetailInfoCard(
                    child: Column(
                      spacing: 12,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          uiStrings.historicalContext.get(appState.language),
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(color: AppColors.accent),
                        ),
                        Text(
                          exhibit.body.get(appState.language),
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),

                  DetailInfoCard(
                    height: 120,
                    child: Column(
                      spacing: 20,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          uiStrings.category.get(appState.language),
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(color: AppColors.accent),
                        ),
                        Text(
                          typeLabel,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ],
                    ),
                  ),

                  ButtonNext(
                    text: uiStrings.exploreConnections.get(appState.language),
                    routePage: GraphViewScreen(exhibit: exhibit, linkService: linkService),
                  ),

                  if (references.isNotEmpty)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 8,
                      children: [
                        Text(
                          uiStrings.references.get(appState.language),
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        ...references.map(
                          (reference) => Text(
                            '${reference.title} — ${reference.author} (${reference.year})',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ),
                      ],
                    ),

                  Text(
                    '${uiStrings.image.get(appState.language)}: ${exhibit.imageCredit}',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
