import 'dart:collection';
import 'package:digital_museum/data/link_data.dart';
import 'package:digital_museum/models/enums.dart';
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

  List<Link> getByExhibit(String exhibitId) => links
      .where((l) => l.fromExhibitId == exhibitId || l.toExhibitId == exhibitId)
      .toList();

  List<Link> getByExhibitAndCertainty(String exhibitId, Certainty certainty) =>
      getByExhibit(exhibitId).where((l) => l.certainty == certainty).toList();

  bool alreadyExist(Link link) {
    return links.any((existingLink) {
      return (existingLink.fromExhibitId == link.fromExhibitId &&
              existingLink.toExhibitId == link.toExhibitId) // same direction
          ||
          (existingLink.fromExhibitId == link.toExhibitId &&
              existingLink.toExhibitId ==
                  link.fromExhibitId); // opposite direction
    });
  }

  List<Link> getNeighbors(String exhibitId) {
    return links.where((link) {
      return link.fromExhibitId == exhibitId || link.toExhibitId == exhibitId;
    }).toList();
  }

  // BFS: Choosing level as wanted
  List<String> getConnectionsByLevel(String startId, {int chooseLevel = 3}) {
    final visited = <String>{startId};
    final queue = Queue<(String, int)>();
    final result = <String>[];

    if(chooseLevel <= 0) return [];

    queue.add((startId, 0));

    while(queue.isNotEmpty) {
      // pop one element from queue and destructuring it fields
      final (id, level) = queue.removeFirst();

      // if the level meets expected level, don't explore their neighbor anymore. just visit their next element from queue
      if(level >= chooseLevel) continue;

      // Visit each neighbor of current node
      for(final link in getNeighbors(id)) {
        // Undirected, so if we're A then our neighbor is B, if we're B then our neighbor is A
        final neighborId = id == link.fromExhibitId ? link.toExhibitId : link.fromExhibitId;

        // if neighbor already visit, adding to set will be false because set is unique
        if(visited.add(neighborId)) {
          result.add(neighborId);
          queue.add((neighborId, level + 1));
        }
      }
    }

    return result;
  }
}
