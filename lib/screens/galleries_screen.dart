import 'package:digital_museum/data/ui_strings.dart';
import 'package:digital_museum/main.dart';
import 'package:digital_museum/screens/exhibit_by_gallery_screen.dart';
import 'package:digital_museum/services/gallery_service.dart';
import 'package:digital_museum/widgets/gallery_card.dart';
import 'package:digital_museum/widgets/language_button.dart';
import 'package:flutter/material.dart';

class GalleriesScreen extends StatelessWidget {
  final GalleryService galleryService;

  const GalleriesScreen({super.key, required this.galleryService});

  @override
  Widget build(BuildContext context) {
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
                        uiStrings.galleriesHeader.get(appState.language),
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

            ...galleryService.galleries.map(
              (g) => GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ExhibitByGalleryScreen(
                        exhibitService: exhibitService,
                        gallery: g,
                      ),
                    ),
                  );
                },
                child: GalleryCard(gallery: g),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
