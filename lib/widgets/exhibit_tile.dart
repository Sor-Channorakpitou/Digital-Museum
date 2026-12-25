import 'package:digital_museum/main.dart';
import 'package:digital_museum/models/exhibit.dart';
import 'package:digital_museum/theme/app_theme.dart';
import 'package:flutter/material.dart';

class ExhibitTile extends StatelessWidget {
  final Exhibit exhibit;

  const ExhibitTile({super.key, required this.exhibit});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.background,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
      
        title: Row(
          spacing: 15,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                exhibit.image,
                width: 100,
                height: 100,
                fit: BoxFit.fill,
                filterQuality: FilterQuality.high,
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 8,
                children: [
                  Text(
                    exhibit.date.get(appState.language),
                    style: Theme.of(context).textTheme.bodyLarge
                        ?.copyWith(color: AppColors.accent),
                  ),

                  Text(
                    exhibit.title.get(appState.language),
                    style: Theme.of(context).textTheme.bodyLarge
                        ?.copyWith(fontWeight: FontWeight.bold),
                    softWrap: true,
                  ),
                  Text(
                    exhibit.summary.get(appState.language),
                    style: Theme.of(context).textTheme.bodyMedium,
                    softWrap: true,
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
