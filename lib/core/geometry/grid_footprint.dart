import 'dart:ui';

import '../../game/world/game_map.dart';
import 'grid_position.dart';


class GridFootprint {
  final Rect bounds;

  const GridFootprint({
    required this.bounds,
  });

  /// Retourne les cases occupées par cette empreinte.
  Set<GridPosition> getTiles(GridPosition origin) {
    final startX = (bounds.left / GameMap.tileSize).floor();
    final startY = (bounds.top / GameMap.tileSize).floor();

    final endX = ((bounds.right - 0.001) / GameMap.tileSize).floor();
    final endY = ((bounds.bottom - 0.001) / GameMap.tileSize).floor();

    final tiles = <GridPosition>{};

    for (int y = startY; y <= endY; y++) {
      for (int x = startX; x <= endX; x++) {
        tiles.add(origin.translate(x, y));
      }
    }

    return tiles;
  }
}