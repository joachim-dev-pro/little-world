import 'dart:ui';
import '../../game/world/game_map.dart';


class GridPosition {
  final int x;
  final int y;

  const GridPosition(this.x, this.y);

  double get pixelX => x * GameMap.tileSize.toDouble();
  double get pixelY => y * GameMap.tileSize.toDouble();

  Offset get pixels => Offset(pixelX, pixelY);

  Rect get bounds => Rect.fromLTWH(
    pixelX,
    pixelY,
    GameMap.tileSize.toDouble(),
    GameMap.tileSize.toDouble(),
  );

  GridPosition translate(int dx, int dy) =>
      GridPosition(x + dx, y + dy);

  factory GridPosition.fromPixels(Offset position) {
    return GridPosition(
      (position.dx / GameMap.tileSize).round(),
      (position.dy / GameMap.tileSize).round(),
    );
  }

  @override
  bool operator ==(Object other) =>
      other is GridPosition &&
      other.x == x &&
      other.y == y;

  @override
  int get hashCode => Object.hash(x, y);

  @override
  String toString() => 'GridPosition($x, $y)';
}