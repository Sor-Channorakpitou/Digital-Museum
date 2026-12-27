import 'package:digital_museum/data/ui_strings.dart';
import 'package:digital_museum/main.dart';
import 'package:digital_museum/models/gallery.dart';
import 'package:digital_museum/screens/exhibit_details_screen.dart';
import 'package:digital_museum/services/exhibit_service.dart';
import 'package:digital_museum/services/link_service.dart';
import 'package:digital_museum/theme/app_theme.dart';
import 'package:digital_museum/widgets/exhibit_tile.dart';
import 'package:digital_museum/widgets/header.dart';
import 'package:flutter/material.dart';

class ExhibitByGalleryScreen extends StatelessWidget {
  final ExhibitService exhibitService;
  final LinkService linkService;
  final Gallery gallery;
  const ExhibitByGalleryScreen({
    super.key,
    required this.exhibitService,
    required this.gallery,
    required this.linkService,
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
            Header(headerName: uiStrings.exhibits.get(appState.language)),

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
                  '${galleryExhibits.length} ${uiStrings.exhibits.get(appState.language)} - ${uiStrings.about.get(appState.language)} ${galleryExhibits.length * 5} ${uiStrings.minutes.get(appState.language)}',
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
                      builder: (context) => ExhibitDetailsScreen(exhibit: e, linkService:linkService ),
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
