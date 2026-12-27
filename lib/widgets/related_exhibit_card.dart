import 'package:digital_museum/main.dart';
import 'package:digital_museum/models/exhibit.dart';
import 'package:digital_museum/screens/exhibit_details_screen.dart';
import 'package:digital_museum/services/link_service.dart';
import 'package:digital_museum/widgets/detail_info_card.dart';
import 'package:flutter/material.dart';

class RelatedExhibitCard extends StatelessWidget {
  final Exhibit exhibit;
  final LinkService linkService;

  const RelatedExhibitCard({
    super.key,
    required this.exhibit,
    required this.linkService,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ExhibitDetailsScreen(
              exhibit: exhibit,
              linkService: linkService,
            ),
          ),
        );
      },
      child: DetailInfoCard(
        child: Row(
          spacing: 12,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                exhibit.image,
                width: 56,
                height: 56,
                fit: BoxFit.cover,
                filterQuality: FilterQuality.high,
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 4,
                children: [
                  Text(
                    exhibit.title.get(appState.language),
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  Text(
                    exhibit.summary.get(appState.language),
                    style: Theme.of(context).textTheme.bodyMedium,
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
