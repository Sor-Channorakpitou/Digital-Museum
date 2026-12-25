import 'package:digital_museum/main.dart';
import 'package:digital_museum/models/exhibit.dart';
import 'package:flutter/material.dart';

class ExhibitCard extends StatelessWidget {
  final Exhibit exhibit;

  const ExhibitCard({super.key, required this.exhibit});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            exhibit.image,
            width: double.infinity,
            height: 110,
            fit: BoxFit.fill,
            filterQuality: FilterQuality.high,
          ),

          const SizedBox(height: 8),

          Text(
            exhibit.title.get(appState.language),
            style: Theme.of(context).textTheme.bodyLarge
                ?.copyWith(fontWeight: FontWeight.bold),
            maxLines: 1,
          ),

          const SizedBox(height: 4),
          Text(
            exhibit.summary.get(appState.language),
            style: Theme.of(context).textTheme.bodyMedium,
            maxLines: 2,
          ),
        ],
      ),
    );
  }
}
