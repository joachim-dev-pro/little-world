import 'package:little_world/game/world/grid_position.dart';


enum MovementDirection {
  up(0, -1),
  down(0, 1),
  left(-1, 0),
  right(1, 0),
  upLeft(-1, -1),
  upRight(1, -1),
  downLeft(-1, 1),
  downRight(1, 1);

  final int dx;
  final int dy;

  const MovementDirection(this.dx, this.dy);

  GridPosition getNextPosition(GridPosition current) {
    return current.translate(dx, dy);
  }

  bool get isDiagonal => dx != 0 && dy != 0;
}