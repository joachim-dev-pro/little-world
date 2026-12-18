/*import 'dart:ui';

import 'package:little_world/game/utils/sprite_definition.dart';
import 'package:little_world/game/utils/sprite_placement.dart';


class PlantSprites {
  static const int cellSize = 16;

  // ===============
  // TREE
  // ===============

  // Placements === //
  static const treeP1 =
      SpritePlacement(offset: Offset(-cellSize * 0.5, -cellSize * 1.5),
                      size: Size(cellSize * 2, cellSize * 2.25));

  static const treeP2 =
      SpritePlacement(offset: Offset(-cellSize * 0.5, -cellSize * 1.5),
                      size: Size(cellSize * 2, cellSize * 2.25));

  static const treeP3 =
      SpritePlacement(offset: Offset(-cellSize * 0.5, -cellSize * 1),
                      size: Size(cellSize * 2, cellSize * 2));

  static const treeP4 =
      SpritePlacement(offset: Offset(cellSize * 0, -cellSize * 0.5),
                      size: Size(cellSize * 1, cellSize * 1.5));

  static const treeP5 =
      SpritePlacement(offset: Offset(cellSize * 0, -cellSize * 0),
                      size: Size(cellSize * 1, cellSize * 1));


  // Sprites === //
  static const treeA1 = SpriteDefinition(
    source: Rect.fromLTWH(
        cellSize * 20, cellSize * 0,
        cellSize * 4, cellSize * 5,
    ),
    placement: SpritePlacement(
        offset: Offset(-cellSize * 0.5, -cellSize * 1.5),
        size: Size(cellSize * 2, cellSize * 2.25),
    ),
  );

  static const treeA2 = SpriteDefinition(
    source: Rect.fromLTWH(
        cellSize * 16, cellSize * 0,
        cellSize * 4, cellSize * 5,
    ),
    placement: SpritePlacement(
        offset: Offset(-cellSize * 0.5, -cellSize * 1.5),
        size: Size(cellSize * 2, cellSize * 2.25),
    ),
  );

  static const treeA3 = SpriteDefinition(
    source: Rect.fromLTWH(
        cellSize * 12, cellSize * 1,
        cellSize * 4, cellSize * 4,
    ),
    placement: SpritePlacement(
        offset: Offset(-cellSize * 0.5, -cellSize * 1),
        size: Size(cellSize * 2, cellSize * 2),
    ),
  );

  static const treeA4 = SpriteDefinition(
    source: Rect.fromLTWH(
        cellSize * 10, cellSize * 2,
        cellSize * 2, cellSize * 3,
    ),
    placement: SpritePlacement(
        offset: Offset(cellSize * 0, -cellSize * 0.5),
        size: Size(cellSize * 1, cellSize * 1.5),
    ),
  );

  static const treeA5 = SpriteDefinition(
    source: Rect.fromLTWH(
        cellSize * 8, cellSize * 3,
        cellSize * 2, cellSize * 2,
    ),
    placement: SpritePlacement(
        offset: Offset(cellSize * 0, -cellSize * 0),
        size: Size(cellSize * 1, cellSize * 1),
    ),
  );



  // ===============
  // FARM PLANTS
  // ===============

  static const plantA2 = SpriteDefinition(
    source: Rect.fromLTWH(
        cellSize * 6,
        cellSize * 0,
        cellSize * 2,
        cellSize * 3,),
    placement: SpritePlacement(
        offset: Offset(
          16 * 0.10,
          16 * -0.50,
        ),
        size: Size(
          16 * 0.75,
          16 * 1.25,
        ),
    ),
  );

  static const plantA1 = SpriteDefinition(
    source: Rect.fromLTWH(
        cellSize * 4,
        cellSize * 0,
        cellSize * 2,
        cellSize * 3,
    ),
    placement: SpritePlacement(
        offset: Offset(
          cellSize * 0.10,
          cellSize * -0.50,
        ),
        size: Size(
          cellSize * 0.75,
          cellSize * 1.25,
        ),
    ),
  );

  static const plantA3 = SpriteDefinition(
    source: Rect.fromLTWH(
        cellSize * 2,
        cellSize * 0,
        cellSize * 2,
        cellSize * 3,
    ),
    placement: SpritePlacement(
        offset: Offset(
          cellSize * 0.10,
          cellSize * -0.50,
        ),
        size: Size(
          cellSize * 0.75,
          cellSize * 1.25,
        ),
    ),
  );

  static const plantA4 = SpriteDefinition(
    source: Rect.fromLTWH(
        cellSize * 0,
        cellSize * 0,
        cellSize * 2,
        cellSize * 3,
    ),
    placement: SpritePlacement(
        offset: Offset(
          cellSize * 0.10,
          cellSize * -0.50,
        ),
        size: Size(
          cellSize * 0.75,
          cellSize * 1.25,
        ),
    ),
  );
}
*/