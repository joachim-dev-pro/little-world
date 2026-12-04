import '../world/game_map.dart';
import '../world/tile.dart';


class TileNeighborhood {
  final GameMap gameMap;

  const TileNeighborhood(this.gameMap);

  bool isType(int x, int y, TileType type) {
    if (x < 0 ||
        y < 0 ||
        x >= gameMap.width ||
        y >= gameMap.height) {
      return false;
    }

    return gameMap.tileAt(x, y) == type;
  }
}
