import 'dart:collection';

import 'package:digital_museum/data/link_data.dart';
import 'package:digital_museum/models/link.dart';

class LinkService {
  final List<Link> links = [
    linkOcEoToAngkorWat,
    linkAngkorBoreiToSamborPreiKuk,
    linkJayavarmanIToAngkorWat,
    linkSamborPreiKukToAngkorWat,
    linkAngkorWatToBayon,
    linkJayavarmanVIIToBayon,
    linkJayavarmanVIIToTaProhm,
    linkWatPhuToAngkorWat,
    linkBanteaySreiToAngkorWat,
    linkTaProhmToBayon,
  ];

  String getOtherExhibitId(Link link, String exhibitId) =>
      link.fromExhibitId == exhibitId ? link.toExhibitId : link.fromExhibitId;

  List<Link> getNeighbors(String exhibitId) {
    return links.where((link) {
      return link.fromExhibitId == exhibitId || link.toExhibitId == exhibitId;
    }).toList();
  }

  // BFS: Choosing level as wanted
  Map<String, List<String>> getConnectionsByLevel(
    String startId, {
    int chooseLevel = 3,
  }) {
    final visited = <String>{startId};
    final queue = Queue<(String, int)>();
    final result = <String, List<String>>{};

    if (chooseLevel <= 0) return result;

    queue.add((startId, 0));

    while (queue.isNotEmpty) {
      // pop one element from queue and destructuring it fields
      final (id, level) = queue.removeFirst();

      // if the level meets expected level, don't explore their neighbor anymore. just visit their next element from queue
      if (level >= chooseLevel) continue;

      final children = <String>[];

      // Visit each neighbor of current node
      for (final link in getNeighbors(id)) {
        // Undirected, so if we're A then our neighbor is B, if we're B then our neighbor is A
        final neighborId = getOtherExhibitId(link, id);

        // if neighbor already visit, adding to set will be false because set is unique
        if (visited.add(neighborId)) {
          children.add(neighborId);
          queue.add((neighborId, level + 1));
        }
      }

      result[id] = children;
    }

    return result;
  }
}
