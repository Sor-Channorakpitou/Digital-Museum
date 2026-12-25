import 'package:digital_museum/data/ui_strings.dart';
import 'package:digital_museum/main.dart';
import 'package:digital_museum/models/gallery.dart';
import 'package:digital_museum/screens/exhibit_details_screen.dart';
import 'package:digital_museum/services/exhibit_service.dart';
import 'package:digital_museum/theme/app_theme.dart';
import 'package:digital_museum/widgets/exhibit_tile.dart';
import 'package:digital_museum/widgets/language_button.dart';
import 'package:flutter/material.dart';

class ExhibitByGalleryScreen extends StatelessWidget {
  final ExhibitService exhibitService;
  final Gallery gallery;
  const ExhibitByGalleryScreen({
    super.key,
    required this.exhibitService,
    required this.gallery,
  });

  @override
  Widget build(BuildContext context) {
    final galleryExhibits = exhibitService.exhibits
        .where((e) => e.galleryId == gallery.id)
        .toList();

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          spacing: 20,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  child: Row(
                    spacing: 10,
                    children: [
                      BackButton(),
                      Text(
                        uiStrings.exhibits.get(appState.language),
                        style: Theme.of(context).textTheme.headlineLarge,
                      ),
                    ],
                  ),
                ),
                LanguageButton(
                  currentLanguage: appState.currentLanguage,
                  onLanguageChanged: (language) =>
                      appState.setLanguage(language),
                ),
              ],
            ),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 18,
              children: [
                Text(
                  gallery.name.get(appState.language),
                  style: Theme.of(context).textTheme.headlineSmall
                      ?.copyWith(color: AppColors.accent),
                ),
                Text(
                  gallery.period.get(appState.language),
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                Text(
                  '${galleryExhibits.length} exhibits - about ${galleryExhibits.length * 5} minutes',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),

            ...galleryExhibits.map(
              (e) => GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ExhibitDetailsScreen(exhibit: e),
                    ),
                  );
                },
                child: ExhibitTile(exhibit: e),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
