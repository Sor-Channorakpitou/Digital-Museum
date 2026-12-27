import 'package:digital_museum/data/ui_strings.dart';
import 'package:digital_museum/main.dart';
import 'package:digital_museum/screens/exhibit_by_gallery_screen.dart';
import 'package:digital_museum/services/gallery_service.dart';
import 'package:digital_museum/services/link_service.dart';
import 'package:digital_museum/widgets/gallery_card.dart';
import 'package:digital_museum/widgets/header.dart';
import 'package:flutter/material.dart';

class GalleriesScreen extends StatelessWidget {
  final GalleryService galleryService;
  final LinkService linkService;

  const GalleriesScreen({super.key, required this.galleryService, required this.linkService});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          spacing: 20,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Header(headerName: uiStrings.viewAllGalleries.get(appState.language)),

            Text(
              uiStrings.galleriesSubtitle.get(appState.language),
              style: Theme.of(context).textTheme.bodyMedium,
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
                        linkService: linkService,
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
