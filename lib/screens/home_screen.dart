import 'package:digital_museum/data/ui_strings.dart';
import 'package:digital_museum/main.dart';
import 'package:digital_museum/screens/exhibit_details_screen.dart';
import 'package:digital_museum/screens/galleries_screen.dart';
import 'package:digital_museum/services/exhibit_service.dart';
import 'package:digital_museum/services/gallery_service.dart';
import 'package:digital_museum/theme/app_theme.dart';
import 'package:digital_museum/widgets/exhibit_card.dart';
import 'package:digital_museum/widgets/language_button.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  final ExhibitService exhibitService;
  final GalleryService galleryService;

  const HomeScreen({
    super.key,
    required this.exhibitService,
    required this.galleryService,
  });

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
                Row(
                  spacing: 10,
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.panelBackground,
                        borderRadius: BorderRadius.circular(8),
                      ),

                      child: const Icon(
                        Icons.museum,
                        color: Color(0xFFFDE68A),
                        size: 20,
                      ),
                    ),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Heritage Explorer',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          uiStrings.appSubtitle.get(appState.language),
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ],
                ),
                LanguageButton(
                  currentLanguage: appState.currentLanguage,
                  onLanguageChanged: (language) =>
                      appState.setLanguage(language),
                ),
              ],
            ),

            // const SizedBox(height: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  uiStrings.heroTitle.get(appState.language),
                  style: Theme.of(context).textTheme.headlineLarge,
                ),

                Text(
                  uiStrings.heroSubtitle.get(appState.language),
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),

            Stack(
              children: [
                Container(
                  height: 250,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Image.asset(
                    'assets/images/angkor_wat.jpg',
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.cover,
                    filterQuality: FilterQuality.high,
                  ),
                ),

                Positioned(
                  top: 15,
                  right: 15,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 4,
                      horizontal: 12,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Text(
                      uiStrings.angkorWat.get(appState.language),
                      style: Theme.of(context).textTheme.bodyLarge
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => GalleriesScreen(galleryService: galleryService)),
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 10,
                  children: [
                    Icon(Icons.arrow_forward),

                    Text(
                      uiStrings.exploreAngkor.get(appState.language),
                      style: Theme.of(context).textTheme.bodyLarge
                          ?.copyWith(color: AppColors.background),
                    ),
                  ],
                ),
              ),
            ),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  uiStrings.recommended.get(appState.language),
                  style: Theme.of(context).textTheme.headlineSmall,
                ),

                const SizedBox(height: 12),

                SizedBox(
                  height: 280,
                  child: ListView.builder(
                    padding: const EdgeInsets.all(8),
                    scrollDirection: Axis.horizontal,
                    itemCount: exhibitService.exhibits.length,
                    itemBuilder: (context, index) => Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: SizedBox(
                        width: 180,
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ExhibitDetailsScreen(
                                  exhibit: exhibitService.exhibits[index],
                                ),
                              ),
                            );
                          },
                          child: ExhibitCard(
                            exhibit: exhibitService.exhibits[index],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
