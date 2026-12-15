import 'dart:ui';

import 'package:little_world/game/utils/sprite_definition.dart';
import 'package:little_world/game/utils/sprite_placement.dart';


class HouseSprites {
  static const int cellSize = 16;
  static const double sizeCoef = cellSize * 0.05;

  /*
  static const Rect completeHouse = Rect.fromLTWH(
    cellSize * 9,
    cellSize * 0,
    cellSize * 5,
    cellSize * 7,
  );*/

  static const completeHouse = SpriteDefinition(
    source: Rect.fromLTWH(
        cellSize * 9,
        cellSize * 0,
        cellSize * 5,
        cellSize * 7,
    ),
    placement: SpritePlacement(
        offset: Offset(
          cellSize * 0,
          cellSize * 0.5 * sizeCoef,
        ),
        size: Size(
          cellSize * 5 * sizeCoef,
          cellSize * 7 * sizeCoef,
        ),
    ),
  );
}