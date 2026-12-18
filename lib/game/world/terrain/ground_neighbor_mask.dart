// ======================================================

  // Détecte les 8 voisins d'une cellule
  // => hors carte = même terrain que la cellule

// ======================================================



import 'package:little_world/game/world/terrain/ground_constants.dart';
import 'package:little_world/game/world/game_map.dart';
import 'package:little_world/game/world/terrain/tile.dart';


class GroundNeighborMask {
  GroundNeighborMask(GameMap map, int x, int y) {
    final self = map.tileAt(x, y);

    TileType at(int nx, int ny) =>
        (nx < 0 || ny < 0 ||
        nx >= map.width || ny >= map.height)
            ? self
            : map.tileAt(nx, ny);
 
    north = at(x, y - 1);
    east = at(x + 1, y);
    south = at(x, y + 1);
    west = at(x - 1, y);

    northWest = at(x - 1, y - 1);
    northEast = at(x + 1, y - 1);
    southWest = at(x - 1, y + 1);
    southEast = at(x + 1, y + 1);
  }
 
  late final TileType north, east, south, west;
  late final TileType northWest, northEast, southWest, southEast;
 

  int sides(TileType t) =>
      (north == t ? Side.north :  0) |
      (east == t ? Side.east :    0) |
      (south == t ? Side.south :  0) |
      (west == t ? Side.west :    0);
 
 
  int diagonals(TileType t) =>
      (northWest == t ? Diagonal.northWest : 0) |
      (northEast == t ? Diagonal.northEast : 0) |
      (southWest == t ? Diagonal.southWest : 0) |
      (southEast == t ? Diagonal.southEast : 0);
}
