import 'terrain/tile.dart';


class GameMap {
  static const int tileSize = 16;
  final List<String> layout;

  GameMap({
    required List<String> layout,
  }) : layout = List<String>.from(layout);


  int get width => layout.first.length;
  int get height => layout.length;

  int get pixelWidth => width * tileSize;
  int get pixelHeight => height * tileSize;


  bool contains(int x, int y) {
    return
      x >= 0 &&
      y >= 0 &&
      x < width &&
      y < height;
  }


  TileType tileAt(int x, int y) {
    return TileType.fromCode(layout[y][x]);
  }


  bool isGrass(int x, int y) {
    if (!contains(x, y)) return false;
    return tileAt(x, y) == TileType.grass;
  }


  void setTile(int x, int y, TileType type) {
    if (!contains(x, y)) {
      throw RangeError('Tile ($x, $y) is outside the map');
    }

    final row = layout[y];
    final code = type.code;

    layout[y] = '${row.substring(0, x)}$code${row.substring(x + 1)}';
  }
}