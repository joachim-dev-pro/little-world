import 'package:little_world/game/objects/components/collidable.dart';
import 'package:little_world/game/world/game_world.dart';

import 'package:little_world/game/world/objects/game_object.dart';
import 'package:little_world/game/objects/components/interactive.dart';
import 'package:little_world/game/world/objects/characters/character_object.dart';
import 'package:little_world/core/geometry/movement_direction.dart';


class InteractionSystem {

  Interactive? findTarget({
    required GameWorld world,
    required CharacterObject interactor,
  }) {
    final (dx, dy) = switch (interactor.direction) {
      MovementDirection.up => (0, -1),
      MovementDirection.down => (0, 1),
      MovementDirection.left => (-1, 0),
      MovementDirection.right => (1, 0),
    };

    // Invalide les directions diagonales
    if (dx == 0 && dy == 0) return null;

    // Case directement devant le joueur
    final targetTile = interactor.gridPosition.translate(dx, dy);

    for (final GameObject object in world.objects.objects) {
      if (!object.isActive) continue;
      if (object is! Interactive) continue;

      // Objet collidable : toutes les cases de l'empreinte comptent
      // Sinon : seulement la case d'ancrage
      final bool hit;

      if (object is Collidable) {
        //final tiles = (object as Collidable)
        //    .collisionFootprint
        //    .getTiles(object.gridPosition);

        final collidable = object as Collidable;
        
        //hit = tiles.contains(targetTile);
        hit = collidable.collisionFootprint
            .getTiles(object.gridPosition)
            .contains(targetTile);
      } else {
        hit = object.gridPosition == targetTile;
      }

      if (hit) return object as Interactive;
    }

    return null;
  }


  void interact({
    required Interactive? target,
    required GameObject interactor,
  }) {
    target?.interact(interactor);
  }
}