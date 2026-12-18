// ======================================================

  // Définit l'ordre des types par couche

  // Convertit les voisins Side et Diagonal en bits

// ======================================================



import 'package:little_world/game/world/terrain/tile.dart';


/// Ordre de superposition
extension TileLayer on TileType {
  int get layer => switch (this) {
        TileType.dirt => 0,
        TileType.water => 1,
        TileType.grass => 2,
      };
}


/// Voisins orthogonaux (bits)
abstract final class Side {
  static const int north = 1;
  static const int east = 2;
  static const int south = 4;
  static const int west = 8;
 
  static const int northWest = north | west;
  static const int northEast = north | east;
  static const int southWest = south | west;
  static const int southEast = south | east;
}

/// Voisins diagonaux (bits)
abstract final class Diagonal {
  static const int northWest = 1;
  static const int northEast = 2;
  static const int southWest = 4;
  static const int southEast = 8;
}