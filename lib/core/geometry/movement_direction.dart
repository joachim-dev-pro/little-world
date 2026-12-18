import 'package:little_world/core/geometry/grid_position.dart';


enum MovementDirection {
  up(0, -1),
  down(0, 1),
  left(-1, 0),
  right(1, 0);

  final int dx;
  final int dy;

  const MovementDirection(this.dx, this.dy);

  GridPosition getNextPosition(GridPosition current) {
    return current.translate(dx, dy);
  }
}