import 'dart:ui';

enum TileType {
  grass,
  dirt,
  water;

  String get code => switch (this) {
    TileType.grass => 'g',
    TileType.dirt => 'p',
    TileType.water => 'w',
  };

  static TileType fromCode(String code) {
    switch (code) {
      case 'p':
        return TileType.dirt;
      case 'w':
        return TileType.water;
      default:
        return TileType.grass;
    }
  }

  Color get color {
    switch (this) {
      case TileType.grass:
        return const Color(0xFF477C45);
      case TileType.dirt:
        return const Color(0xFFB69A69);
      case TileType.water:
        return const Color(0xFF367D9C);
    }
  }
}