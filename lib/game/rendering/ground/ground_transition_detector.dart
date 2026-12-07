import 'ground_transition_shape.dart';
import '../tile_neighborhood.dart';
import '../../world/tile.dart';


class GroundTransitionDetector {
  final TileNeighborhood neighborhood;

  const GroundTransitionDetector(
    this.neighborhood
  );


  GroundTransitionShape detectBorder(
    int x, int y,
    TileType target,
  ) {
    final top = neighborhood.isType(x, y - 1, target);
    final bottom = neighborhood.isType(x, y + 1, target);
    final left = neighborhood.isType(x - 1, y, target);
    final right = neighborhood.isType(x + 1, y, target);

    final topRight = neighborhood.isType(x + 1, y - 1, target);
    final topLeft = neighborhood.isType(x - 1, y - 1, target);
    final bottomRight = neighborhood.isType(x + 1, y + 1, target);
    final bottomLeft = neighborhood.isType(x - 1, y + 1, target);

    if (top && topRight && !topLeft) {
      return GroundTransitionShape.topLeft;
    }
    if (top && topLeft && !topRight) {
      return GroundTransitionShape.topRight;
    }

    if (bottom && bottomRight && !bottomLeft) {
      return GroundTransitionShape.bottomLeft;
    }
    if (bottom && bottomLeft && !bottomRight) {
      return GroundTransitionShape.bottomRight;
    }

    if (right && topRight && !bottomRight) {
      return GroundTransitionShape.topLeft;
    }
    if (right && bottomRight && !topRight) {
      return GroundTransitionShape.bottomLeft;
    }

    if (left && topLeft && !bottomLeft) {
      return GroundTransitionShape.topRight;
    }
    if (left && bottomLeft && !topLeft) {
      return GroundTransitionShape.bottomRight;
    }

    if (top) return GroundTransitionShape.top;
    if (bottom) return GroundTransitionShape.bottom;
    if (left) return GroundTransitionShape.left;
    if (right) return GroundTransitionShape.right;

    return GroundTransitionShape.none;
  }


  GroundTransitionShape detectCorner(
    int x, int y,
    TileType target,
  ) {
    final top = neighborhood.isType(x, y - 1, target);
    final bottom = neighborhood.isType(x, y + 1, target);
    final left = neighborhood.isType(x - 1, y, target);
    final right = neighborhood.isType(x + 1, y, target);

    final topLeft = neighborhood.isType(x - 1, y - 1, target);
    final topRight = neighborhood.isType(x + 1, y - 1, target);
    final bottomLeft = neighborhood.isType(x - 1, y + 1, target);
    final bottomRight = neighborhood.isType(x + 1, y + 1, target);

    // === CORNERS INTERIEURS

    if (top && left && topLeft) {
      return GroundTransitionShape.topLeft;
    }
    if (top && right && topRight) {
      return GroundTransitionShape.topRight;
    }

    if (bottom && left && bottomLeft) {
      return GroundTransitionShape.bottomLeft;
    }
    if (bottom && right && bottomRight) {
      return GroundTransitionShape.bottomRight;
    }


    // === CORNERS EXTERIEURS
    /*
    if (top && left && !topLeft) {
      return GroundTransitionShape.topLeft;
    }
    if (top && right && !topRight) {
      return GroundTransitionShape.topRight;
    }

    if (bottom && left && !bottomLeft) {
      return GroundTransitionShape.bottomLeft;
    }
    if (bottom && right && !bottomRight) {
      return GroundTransitionShape.bottomRight;
    }
    */

    return GroundTransitionShape.none;
  }
}