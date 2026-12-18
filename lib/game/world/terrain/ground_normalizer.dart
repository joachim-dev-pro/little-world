// ======================================================

  // Convertit les cellules hautes qu'aucun sprite ne sait dessiner
  // (bande d'une case, cellule entourée sur 3 côtés, deux diagonales…)
  // au terrain bas qui les touche.

  // A appeler après génération/édition de la carte

// ======================================================
 



import 'package:little_world/game/world/terrain/ground_neighbor_mask.dart';
import 'package:little_world/game/world/terrain/ground_resolver.dart';

import 'package:little_world/game/world/game_map.dart';
import 'package:little_world/core/geometry/grid_position.dart';
import 'package:little_world/game/world/terrain/tile.dart';


class GroundNormalizer {

  static void normalize(GameMap map) {
    var changed = true;

    while (changed) {
      final changes = <GridPosition, TileType>{};
      
      for (var y = 0; y < map.height; y++) {
        for (var x = 0; x < map.width; x++) {
          final self = map.tileAt(x, y);
          final neighbors = GroundNeighborMask(map, x, y);
 
          TileType? touching;
          var drawable = false;

          for (final lower in GroundResolver.lowerTerrains(self)) {
            final sides = neighbors.sides(lower);
            final diagonals = neighbors.diagonals(lower);

            if (sides == 0 && diagonals == 0) continue;

            touching ??= lower;

            final sprite = GroundResolver.transitionFor(
              self,
              lower,
              sides,
              diagonals,
            );

            if (sprite != null) {
              drawable = true;
              break;
            }
          }
 
          if (touching != null && !drawable) {
            changes[GridPosition(x, y)] = touching;
          }
        }
      }

      for (final entry in changes.entries) {
        map.setTile(
          entry.key.x,
          entry.key.y,
          entry.value,
        );
      }

      changed = changes.isNotEmpty;
    }
  }

}