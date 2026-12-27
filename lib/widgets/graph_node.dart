import 'package:digital_museum/main.dart';
import 'package:digital_museum/models/exhibit.dart';
import 'package:digital_museum/theme/app_theme.dart';
import 'package:flutter/material.dart';

class GraphNode extends StatelessWidget {
  final Exhibit exhibit;
  final int level;
  const GraphNode({super.key, required this.exhibit, required this.level});

  @override
  Widget build(BuildContext context) {
    final bool isParent = level == 0;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: isParent ? const Color(0xFFFFF7ED) : AppColors.background,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isParent ? AppColors.accent : AppColors.border,
          width: isParent ? 2 : 1,
        ),
      ),
      child: Row(
        spacing: 10,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              exhibit.image,
              width: 48,
              height: 48,
              fit: BoxFit.cover,
              filterQuality: FilterQuality.high,
            ),
          ),
          Expanded(
            child: Text(
              exhibit.title.get(appState.language),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.text,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
