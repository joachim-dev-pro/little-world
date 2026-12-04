import 'dart:math' as math;
import 'dart:ui';

import '../world/game_map.dart';


class GameCamera {
  final Size viewportSize;

  Offset position;

  GameCamera({
    required this.viewportSize,
    this.position = Offset.zero,
  });


  // Zone du monde actuellement visible.
  Rect get worldRect => Rect.fromLTWH(
    position.dx,
    position.dy,
    viewportSize.width,
    viewportSize.height,
  );


  // Dimensions de la zone visible exprimées en tiles.
  int get firstTileX => (worldRect.left / GameMap.tileSize).floor();
  int get firstTileY => (worldRect.top / GameMap.tileSize).floor();

  int get endTileX => (worldRect.right / GameMap.tileSize).ceil();
  int get endTileY => (worldRect.bottom / GameMap.tileSize).ceil();


  // Déplacement de la caméra avec respect des limites de la carte.
  void moveTo(Offset newPosition, GameMap gameMap) {
    final maxX = math.max(
      0.0,
      gameMap.pixelWidth - viewportSize.width,
    );

    final maxY = math.max(
      0.0,
      gameMap.pixelHeight - viewportSize.height,
    );

    position = Offset(
      newPosition.dx.clamp(0.0, maxX),
      newPosition.dy.clamp(0.0, maxY),
    );
  }


  // Suivre une cible
  void follow(Offset target, GameMap gameMap) {
    final newPosition =
      Offset(
        target.dx - viewportSize.width / 2,
        target.dy - viewportSize.height / 2,
      );

    moveTo(newPosition, gameMap);
  }
  

  // Décalage de centrage si la carte est plus petite que l'écran.
  Offset getMapAlignmentOffset(GameMap gameMap) {
    return Offset(
      math.max(0.0, (viewportSize.width - gameMap.pixelWidth) / 2),
      math.max(0.0, (viewportSize.height - gameMap.pixelHeight) / 2),
    );
  }
}