import 'package:digital_museum/data/ui_strings.dart';
import 'package:digital_museum/main.dart';
import 'package:digital_museum/models/gallery.dart';
import 'package:digital_museum/theme/app_theme.dart';
import 'package:flutter/material.dart';

class GalleryCard extends StatelessWidget {
  final Gallery gallery;

  const GalleryCard({super.key, required this.gallery});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.background,
        border: Border.all(
          color: AppColors.border
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8,
          children: [
            Text(
              '${uiStrings.galleriesHeader.get(appState.language)} - ${gallery.period.get(appState.language)}',
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: AppColors.accent),
            ),

            Text(
              gallery.name.get(appState.language),
              style: Theme.of(context).textTheme.bodyLarge
            ),

          ],
        ),
      ),
    );
  }
}
