import 'package:digital_museum/data/ui_strings.dart';
import 'package:digital_museum/main.dart';
import 'package:digital_museum/models/exhibit.dart';
import 'package:digital_museum/services/link_service.dart';
import 'package:digital_museum/theme/app_theme.dart';
import 'package:digital_museum/widgets/graph_node.dart';
import 'package:digital_museum/widgets/header.dart';
import 'package:digital_museum/widgets/level_button.dart';
import 'package:digital_museum/widgets/related_exhibit_card.dart';
import 'package:flutter/material.dart';

class GraphViewScreen extends StatefulWidget {
  final Exhibit exhibit;
  final LinkService linkService;

  const GraphViewScreen({
    super.key,
    required this.linkService,
    required this.exhibit,
  });

  @override
  State<GraphViewScreen> createState() => _GraphViewScreenState();
}

class _GraphViewScreenState extends State<GraphViewScreen> {
  int choosenLevel = 1;

  void handleLevel(int level) {
    if (level < 1 || level > 3) return;

    setState(() {
      choosenLevel = level;
    });
  }

  Widget buildHierachy(Exhibit exhibit, Map<String, List<Exhibit>> childrenByParent,int depth) {

    final children = childrenByParent[exhibit.id] ?? const <Exhibit>[];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GraphNode(exhibit: exhibit, level: depth),
        if (children.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(left: 24, top: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 12,
              children: [
                for (final child in children)
                  buildHierachy(child, childrenByParent, depth + 1),
              ],
            ),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {

    final directLinks = widget.linkService.getNeighbors(widget.exhibit.id);

    final neighborIds = directLinks.map((link) => widget.linkService.getOtherExhibitId(link, widget.exhibit.id)).toList();
    final neighborExhibits = exhibitService.getByIds(neighborIds);
    final childIdsByParent = widget.linkService.getConnectionsByLevel(widget.exhibit.id, chooseLevel: choosenLevel);

    final childrenByParent = <String, List<Exhibit>>{};

    for (final entry in childIdsByParent.entries) {
      childrenByParent[entry.key] = exhibitService.getByIds(entry.value);
    }

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 20,
          children: [
            Header(headerName: uiStrings.connections.get(appState.language)),

            Text(
              '${widget.exhibit.title.get(appState.language)} · ${directLinks.length} ${uiStrings.links.get(appState.language)}',
              style: Theme.of(context).textTheme.bodyMedium,
            ),

            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        uiStrings.neighborLevels.get(appState.language),
                        style: Theme.of(context).textTheme.bodyLarge
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        '${uiStrings.stepsFrom.get(appState.language)} ${widget.exhibit.title.get(appState.language)}',
                        style: Theme.of(context).textTheme.bodyMedium
                            ?.copyWith(fontSize: 12),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                LevelButton(
                  choosenLevel: choosenLevel,
                  onLevelChanged: handleLevel,
                ),
              ],
            ),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF4F4F5),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.border),
              ),
              child: buildHierachy(widget.exhibit, childrenByParent, 0),
            ),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 12,
              children: [
                Text(
                  uiStrings.moreConnections.get(appState.language),
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                ...neighborExhibits.map(
                  (exhibit) => RelatedExhibitCard(
                    exhibit: exhibit,
                    linkService: widget.linkService,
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
