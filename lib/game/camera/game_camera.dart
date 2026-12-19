import 'dart:math' as math;
import 'dart:ui';

import 'package:little_world/game/world/game_map.dart';


class GameCamera {
  final Size viewportSize;
  Offset position;
  double zoom;

  GameCamera({
    required this.viewportSize,
    this.position = Offset.zero,
    this.zoom = 1.0,
  });


  double get visibleWidth => viewportSize.width / zoom;
  double get visibleHeight => viewportSize.height / zoom;


  // Zone du monde actuellement visible.
  Rect get worldRect => Rect.fromLTWH(
    position.dx,
    position.dy,
    visibleWidth,
    visibleHeight,
  );


  // Dimensions de la zone visible exprimées en tiles.
  int get firstTileX => (worldRect.left / GameMap.tileSize).floor();
  int get firstTileY => (worldRect.top / GameMap.tileSize).floor();

  int get endTileX => (worldRect.right / GameMap.tileSize).ceil();
  int get endTileY => (worldRect.bottom / GameMap.tileSize).ceil();


  void setZoom(double value, GameMap gameMap) {
    zoom = value.clamp(0.75, 2);
    moveTo(position, gameMap);
  }


  // Déplacement de la caméra avec respect des limites de la carte.
  void moveTo(Offset newPosition, GameMap gameMap) {
    final maxX = math.max(
      0.0,
      gameMap.pixelWidth - visibleWidth,
    );

    final maxY = math.max(
      0.0,
      gameMap.pixelHeight - visibleHeight,
    );

    position = Offset(
      newPosition.dx.clamp(0.0, maxX),
      newPosition.dy.clamp(0.0, maxY),
    );
  }


  // Suivre une cible
  void follow(Offset target, GameMap gameMap) {
    final newPosition = Offset(
      target.dx - visibleWidth / 2,
      target.dy - visibleHeight / 2,
    );

    moveTo(newPosition, gameMap);
  }
  

  // Décalage de centrage si la carte est plus petite que l'écran.
  Offset getMapAlignmentOffset(GameMap gameMap) {
    return Offset(
      math.max(
        0.0,
        (viewportSize.width - gameMap.pixelWidth * zoom) / 2,
      ),
      math.max(
        0.0,
        (viewportSize.height - gameMap.pixelHeight * zoom) / 2,
      ),
    );
  }
}