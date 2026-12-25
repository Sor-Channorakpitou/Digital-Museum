import 'package:digital_museum/data/ui_strings.dart';
import 'package:digital_museum/main.dart';
import 'package:digital_museum/models/exhibit.dart';
import 'package:digital_museum/screens/connection_map_screen.dart';
import 'package:digital_museum/theme/app_theme.dart';
import 'package:digital_museum/widgets/language_button.dart';
import 'package:flutter/material.dart';

class ExhibitDetailsScreen extends StatelessWidget {
  final Exhibit exhibit;

  const ExhibitDetailsScreen({super.key, required this.exhibit});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Image.asset(
                  exhibit.image,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: 300,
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

                  Text(
                    exhibit.date.get(appState.language),
                    style: Theme.of(context).textTheme.headlineSmall
                        ?.copyWith(color: AppColors.accent),
                  ),
                  Text(
                    exhibit.summary.get(appState.language),
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),

                  Text(
                    exhibit.body.get(appState.language),
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),

                  Container(
                    width: double.infinity,
                    height: 200,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      border: Border.all(color: AppColors.border),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      spacing: 20,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          uiStrings.historicalContext.get(appState.language),
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(color: AppColors.accent),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Place'),
                            Text(exhibit.summary.get(appState.language)),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Place'),
                            Text(exhibit.summary.get(appState.language)),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Place'),
                            Text(exhibit.summary.get(appState.language)),
                          ],
                        ),
                      ],
                    ),
                  ),

                  Container(
                    width: double.infinity,
                    height: 120,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      border: Border.all(color: AppColors.border),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      spacing: 20,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          uiStrings.historicalContext.get(appState.language),
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        Text(
                          exhibit.type.toString(),
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(color: AppColors.accent),
                        ),
                      ],
                    ),
                  ),

                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => GraphViewScreen(),
                        ),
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
                            uiStrings.exploreConnections.get(appState.language),
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(color: AppColors.background),
                          ),
                        ],
                      ),
                    ),
                  ),

                  Text(
                    'Image: ${exhibit.imageCredit}',
                    style: Theme.of(context).textTheme.bodyMedium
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
