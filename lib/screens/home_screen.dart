import 'package:digital_museum/data/ui_strings.dart';
import 'package:digital_museum/main.dart';
import 'package:digital_museum/screens/exhibit_details_screen.dart';
import 'package:digital_museum/screens/galleries_screen.dart';
import 'package:digital_museum/services/exhibit_service.dart';
import 'package:digital_museum/services/gallery_service.dart';
import 'package:digital_museum/services/link_service.dart';
import 'package:digital_museum/theme/app_theme.dart';
import 'package:digital_museum/widgets/button_next.dart';
import 'package:digital_museum/widgets/exhibit_card.dart';
import 'package:digital_museum/widgets/language_button.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  final ExhibitService exhibitService;
  final LinkService linkService;
  final GalleryService galleryService;

  const HomeScreen({
    super.key,
    required this.exhibitService,
    required this.galleryService,
    required this.linkService,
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
                          appName,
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
                  left: 15,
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
                      uiStrings.featuredExhibit.get(appState.language),
                      style: Theme.of(context).textTheme.bodyMedium
                          ?.copyWith(color: Colors.black),
                    ),
                  ),
                ),

                Positioned(
                  left: 15,
                  right: 15,
                  bottom: 15,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 8,horizontal: 10),
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            uiStrings.periodLocation.get(appState.language),
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                          Text(
                            uiStrings.angkorWat.get(appState.language),
                            style: Theme.of(context).textTheme.headlineLarge
                                ?.copyWith(color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            ButtonNext(
              text: uiStrings.exploreAngkor.get(appState.language),
              routePage: GalleriesScreen(galleryService: galleryService, linkService: linkService),
            ),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      uiStrings.recommended.get(appState.language),
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => GalleriesScreen(
                              galleryService: galleryService,
                              linkService: linkService,
                            ),
                          ),
                        );
                      },
                      child: Text(
                        uiStrings.viewAll.get(appState.language),
                      ),
                    ),
                  ],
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
                                  linkService: linkService,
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
