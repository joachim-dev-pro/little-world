import 'dart:ui';

import 'package:little_world/game/objects/components/collidable.dart';
import 'package:little_world/game/world/game_world.dart';
import 'package:little_world/game/world/game_map.dart';
import 'package:little_world/game/world/game_player.dart';
import 'package:little_world/game/world/grid_position.dart';
import 'package:little_world/game/world/tile.dart';


class CollisionSystem {
  static const int tileSize = GameMap.tileSize;


  /// Retourne toutes les cases occupées par une hitbox.
  static Set<GridPosition> getOccupiedTiles(Rect rect) {
    final startX = (rect.left / tileSize).floor();
    final startY = (rect.top / tileSize).floor();

    // Les bords droit et inférieur sont exclusifs.
    final endX = ((rect.right - 0.001) / tileSize).floor();
    final endY = ((rect.bottom - 0.001) / tileSize).floor();

    final tiles = <GridPosition>{};

    for (int y = startY; y <= endY; y++) {
      for (int x = startX; x <= endX; x++) {
        tiles.add(GridPosition(x, y));
      }
    }

    return tiles;
  }


  /// Vérifie si une hitbox peut occuper une position donnée.
  static bool canOccupy(Rect rect, GameWorld world) {
    final occupiedTiles = getOccupiedTiles(rect);
    final map = world.map;

    // Vérification du terrain.
    for (final tile in occupiedTiles) {
      if (!map.contains(tile.x, tile.y))
          {return false;}

      if (map.tileAt(tile.x, tile.y) == TileType.water)
          {return false;}
    }

    
    // Vérification des objets bloquants.
    final blockedTiles = <GridPosition>{};

    for (final object in world.objects.collidableObjects) {
      if (!object.isActive) continue;
      
      final collidable = object as Collidable;

      blockedTiles.addAll(
        collidable.collisionFootprint.getTiles(object.gridPosition),
      );
    }

    return !occupiedTiles.any(blockedTiles.contains);
  }


  /// Vérifier si le joueur peut rejoindre une case.
  static bool canMoveTo(
    GamePlayer player,
    GridPosition destination,
    GameWorld world,
  ) {
    final current = player.gridPosition;

    final dx = destination.x - current.x;
    final dy = destination.y - current.y;

    // Un déplacement doit concerner une case voisine.
    if (dx.abs() > 1 || dy.abs() > 1)
        {return false;}

    // Pas de déplacement vers la même case.
    if (dx == 0 && dy == 0)
        {return false;}
    
    // Rectangle de collision à destination.
    final movement = destination.pixels - current.pixels;
    final destinationRect = player.rect.shift(movement);

    // Vérification de la destination.
    if (!canOccupy(destinationRect, world))
        {return false;}

    // Empêche de couper les coins en diagonale.
    if (dx != 0 && dy != 0) {
      final horizontalRect = player.rect.shift(
        Offset(dx * tileSize.toDouble(), 0),
      );

      final verticalRect = player.rect.shift(
        Offset(0, dy * tileSize.toDouble()),
      );

      if (!canOccupy(horizontalRect, world) ||
          !canOccupy(verticalRect, world))
        {return false;}
    }

    return true;
  }


  /*
  /// Déplace le joueur en vérifiant séparément les deux axes.
  static void movePlayer(
    GamePlayer player,
    Offset movement,
    GameWorld world,
  ) {
    // Déplacement horizontal.
    if (movement.dx != 0) {
      final nextRect = player.rect.shift(
        Offset(movement.dx, 0),
      );

      if (canOccupy(nextRect, world)) {
        player.position += Offset(movement.dx, 0);
      }
    }

    // Déplacement vertical.
    if (movement.dy != 0) {
      final nextRect = player.rect.shift(
        Offset(0, movement.dy),
      );

      if (canOccupy(nextRect, world)) {
        player.position += Offset(0, movement.dy);
      }
    }
  }
  */
}