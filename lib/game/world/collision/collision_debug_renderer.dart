import 'dart:ui';

import 'package:little_world/game/world/game_world.dart';
import 'package:little_world/game/objects/components/collidable.dart';


class CollisionDebugRenderer {
  static void render(Canvas canvas, GameWorld world) {
    final hitboxPaint = Paint()
      ..color = const Color(0xFFFFC857)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    final tilePaint = Paint()
      ..color = const Color(0x55FF3333)
      ..style = PaintingStyle.fill;

    final tileBorderPaint = Paint()
      ..color = const Color(0xFFFF5555)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    for (final object in world.objects.collidableObjects) {
      final collidable = object as Collidable;

      // Position réelle de la hitbox dans le monde.
      final hitbox = collidable.collisionFootprint.bounds.shift(
        object.position,
      );

      // Affichage du rectangle de collision.
      canvas.drawRect(hitbox, hitboxPaint);

      // Conversion de l'empreinte en cases de la grille.
      final blockedTiles = collidable.collisionFootprint.getTiles(
        object.gridPosition,
      );

      // Affichage des cases bloquées.
      for (final tile in blockedTiles) {
        canvas.drawRect(tile.bounds, tilePaint);
        canvas.drawRect(tile.bounds, tileBorderPaint);
      }
    }
  }
}