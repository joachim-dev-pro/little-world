import 'dart:ui';

import 'package:little_world/assets/sprites/sprite_definition.dart';
import 'package:little_world/assets/sprites/sprite_placement.dart';


class VegetationSprites {
  static const int cellSize = 16;

  // ===============
  // TREE
  // ===============

  static const treePlacement =
      SpritePlacement(
        offset: Offset(-2, -3),
        size: Size(54, 54),
      );

  static const forestTreePlacement =
      SpritePlacement(
        offset: Offset(-6, -8),
        size: Size(50, 50),
      );

  static const greenTree = SpriteDefinition(
    source: Rect.fromLTWH(
        cellSize * 0,
        cellSize * 6,
        cellSize * 3,
        cellSize * 3,
    ),
    placement: treePlacement,
  );

  static const redTree = SpriteDefinition(
    source: Rect.fromLTWH(
        cellSize * 9,
        cellSize * 6,
        cellSize * 3,
        cellSize * 3,
    ),
    placement: treePlacement,
  );

  static const greenForestTree = SpriteDefinition(
    source: Rect.fromLTWH(
        cellSize * 12,
        cellSize * 5,
        cellSize * 3,
        cellSize * 3,
    ),
    placement: forestTreePlacement,
  );


  // ===============
  // GRASS
  // ===============

  static const List<SpriteDefinition> grasses = [
    grass01, grass02, grass03, grass04,
    grass05, /*grass06,*/ grass07, grass08,
    /*grass09, grass10,*/ grass11, grass12,
  ];

  static const grassPlacement =
      SpritePlacement(
        offset: Offset.zero,
        size: Size(12, 12),
      );

  static const grass01 = SpriteDefinition(
    source: Rect.fromLTWH(
        cellSize * 0,
        cellSize * 9,
        cellSize * 1,
        cellSize * 1,
    ),
    placement: grassPlacement,
  );

  static const grass02 = SpriteDefinition(
    source: Rect.fromLTWH(
        cellSize * 1,
        cellSize * 9,
        cellSize * 1,
        cellSize * 1,
    ),
    placement: grassPlacement,
  );

  static const grass03 = SpriteDefinition(
    source: Rect.fromLTWH(
        cellSize * 2,
        cellSize * 9,
        cellSize * 1,
        cellSize * 1,
    ),
    placement: grassPlacement,
  );

  static const grass04 = SpriteDefinition(
    source: Rect.fromLTWH(
        cellSize * 3,
        cellSize * 9,
        cellSize * 1,
        cellSize * 1,
    ),
    placement: grassPlacement,
  );

  static const grass05 = SpriteDefinition(
    source: Rect.fromLTWH(
        cellSize * 0,
        cellSize * 10,
        cellSize * 1,
        cellSize * 1,
    ),
    placement: grassPlacement,
  );

  static const grass06 = SpriteDefinition(
    source: Rect.fromLTWH(
        cellSize * 1,
        cellSize * 10,
        cellSize * 1,
        cellSize * 1,
    ),
    placement: grassPlacement,
  );

  static const grass07 = SpriteDefinition(
    source: Rect.fromLTWH(
        cellSize * 2,
        cellSize * 10,
        cellSize * 1,
        cellSize * 1,
    ),
    placement: grassPlacement,
  );

  static const grass08 = SpriteDefinition(
    source: Rect.fromLTWH(
        cellSize * 3,
        cellSize * 10,
        cellSize * 1,
        cellSize * 1,
    ),
    placement: grassPlacement,
  );

  static const grass09 = SpriteDefinition(
    source: Rect.fromLTWH(
        cellSize * 0,
        cellSize * 11,
        cellSize * 1,
        cellSize * 1,
    ),
    placement: grassPlacement,
  );

  static const grass10 = SpriteDefinition(
    source: Rect.fromLTWH(
        cellSize * 1,
        cellSize * 11,
        cellSize * 1,
        cellSize * 1,
    ),
    placement: grassPlacement,
  );

  static const grass11 = SpriteDefinition(
    source: Rect.fromLTWH(
        cellSize * 2,
        cellSize * 11,
        cellSize * 1,
        cellSize * 1,
    ),
    placement: grassPlacement,
  );

  static const grass12 = SpriteDefinition(
    source: Rect.fromLTWH(
        cellSize * 3,
        cellSize * 11,
        cellSize * 1,
        cellSize * 1,
    ),
    placement: grassPlacement,
  );


  // ===============
  // FLOWERS
  // ===============

  static const flowerPink = SpriteDefinition(
    source: Rect.fromLTWH(
        cellSize * 12,
        cellSize * 10,
        cellSize * 1,
        cellSize * 2,
    ),
    placement: SpritePlacement(
        offset: Offset(
          cellSize * 0.25,
          cellSize * -0.25,
        ),
        size: Size(
          cellSize * 0.5,
          cellSize * 1,
        ),
    ),
  );

  static const flowerPinkStage2 = SpriteDefinition(
    source: Rect.fromLTWH(
        cellSize * 13,
        cellSize * 10,
        cellSize * 1,
        cellSize * 2,
    ),
    placement: SpritePlacement(
        offset: Offset(
          cellSize * 0.25,
          cellSize * -0.25,
        ),
        size: Size(
          cellSize * 0.5,
          cellSize * 1,
        ),
    ),
  );

  static const flowerPinkStage3 = SpriteDefinition(
    source: Rect.fromLTWH(
        cellSize * 14,
        cellSize * 10,
        cellSize * 1,
        cellSize * 2,
    ),
    placement: SpritePlacement(
        offset: Offset(
          cellSize * 0.25,
          cellSize * -0.25,
        ),
        size: Size(
          cellSize * 0.5,
          cellSize * 1,
        ),
    ),
  );
}