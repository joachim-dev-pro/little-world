import 'dart:ui';

import 'package:little_world/assets/sprites/sprite_definition.dart';
import 'package:little_world/assets/sprites/sprite_placement.dart';


class VegetalResourcesSprites {
  static const int cellSize = 16;

  // ===============
  // ITEM
  // ===============

    // Consumable === //
  static const grape = SpriteDefinition(
    source: Rect.fromLTWH(
        cellSize * 36, cellSize * 0,
        cellSize * 1, cellSize * 1,
    ),
    placement: SpritePlacement(
        offset: Offset(-cellSize * 0, -cellSize * 0),
        size: Size(cellSize * 1, cellSize * 1),
    ),
  );

  static const berryPurple = SpriteDefinition(
    source: Rect.fromLTWH(
        cellSize * 41, cellSize * 0,
        cellSize * 1, cellSize * 1,
    ),
    placement: SpritePlacement(
        offset: Offset(-cellSize * 0, -cellSize * 0),
        size: Size(cellSize * 1, cellSize * 1),
    ),
  );

  static const lemon = SpriteDefinition(
    source: Rect.fromLTWH(
        cellSize * 41, cellSize * 1,
        cellSize * 1, cellSize * 1,
    ),
    placement: SpritePlacement(
        offset: Offset(-cellSize * 0, -cellSize * 0),
        size: Size(cellSize * 1, cellSize * 1),
    ),
  );

    // Seed === //
  static const seedGrape = SpriteDefinition(
    source: Rect.fromLTWH(
        cellSize * 36,
        cellSize * 14 + (cellSize / 2.5),
        cellSize * 1, cellSize * 1,
    ),
    placement: SpritePlacement(
        offset: Offset(-cellSize * 1, -cellSize * 1),
        size: Size(cellSize * 1, cellSize * 1),
    ),
  );

  static const seedLemon = SpriteDefinition(
    source: Rect.fromLTWH(
        cellSize * 36,
        cellSize * 20 + (cellSize / 2.5),
        cellSize * 1, cellSize * 1,
    ),
    placement: SpritePlacement(
        offset: Offset(-cellSize * 1, -cellSize * 1),
        size: Size(cellSize * 1, cellSize * 1),
    ),
  );



  // ===============
  // RESOURCE
  // ===============

  /// ===== TREE ====== ///
  /// 
  // Placements === //
  static const treeP1_4x5 = SpritePlacement(
      offset: Offset(-cellSize * 0.5, -cellSize * 1.5),
      size: Size(cellSize * 2, cellSize * 2.25));

  static const treeP1_4x4 = SpritePlacement(
      offset: Offset(-cellSize * 0.5, -cellSize * 1.2),
      size: Size(cellSize * 2, cellSize * 2));

  static const treeP3 = SpritePlacement(
      offset: Offset(-cellSize * 0.45, -cellSize * 1.15),
      size: Size(cellSize * 2, cellSize * 2));

  static const treeP4 = SpritePlacement(
      offset: Offset(cellSize * 0, -cellSize * 0.6),
      size: Size(cellSize * 1, cellSize * 1.5));

  static const treeP5 = SpritePlacement(
      offset: Offset(cellSize * 0, -cellSize * 0.1),
      size: Size(cellSize * 1, cellSize * 1));


  // Sprites === //

    // - berry purple
  static const treeBerryPurple1 = SpriteDefinition(
    source: Rect.fromLTWH(cellSize * 26, cellSize * 0,
                          cellSize * 4, cellSize * 5),
    placement: treeP1_4x5,
  );

  static const treeBerryPurple2 = SpriteDefinition(
    source: Rect.fromLTWH(cellSize * 22, cellSize * 0,
                          cellSize * 4, cellSize * 5),
    placement: treeP1_4x5,
  );

  static const treeBerryPurple3 = SpriteDefinition(
    source: Rect.fromLTWH(cellSize * 18, cellSize * 1,
                          cellSize * 4, cellSize * 4),
    placement: treeP3,
  );

  static const treeBerryPurple4 = SpriteDefinition(
    source: Rect.fromLTWH(cellSize * 16, cellSize * 2,
                          cellSize * 2, cellSize * 3),
    placement: treeP4,
  );

  static const treeBerryPurple5 = SpriteDefinition(
    source: Rect.fromLTWH(cellSize * 14, cellSize * 3,
                          cellSize * 2, cellSize * 2),
    placement: treeP5,
  );

    // - lemon
  static const treeLemon1 = SpriteDefinition(
    source: Rect.fromLTWH(cellSize * 26, cellSize * 5,
                          cellSize * 4, cellSize * 4),
    placement: treeP1_4x4,
  );

  static const treeLemon2 = SpriteDefinition(
    source: Rect.fromLTWH(cellSize * 22, cellSize * 5,
                          cellSize * 4, cellSize * 4),
    placement: treeP1_4x4,
  );

  static const treeLemon3 = SpriteDefinition(
    source: Rect.fromLTWH(cellSize * 18, cellSize * 5,
                          cellSize * 4, cellSize * 4),
    placement: treeP3,
  );

  static const treeLemon4 = SpriteDefinition(
    source: Rect.fromLTWH(cellSize * 16, cellSize * 6,
                          cellSize * 2, cellSize * 3),
    placement: treeP4,
  );

  static const treeLemon5 = SpriteDefinition(
    source: Rect.fromLTWH(cellSize * 14, cellSize * 7,
                          cellSize * 2, cellSize * 2),
    placement: treeP5,
  );



  /// ===== FARM PLANTS ====== ///

    // - Grape
  static const plantGrape1 = SpriteDefinition(
    source: Rect.fromLTWH(
        cellSize * 6, cellSize * 0,
        cellSize * 2, cellSize * 3,),
    placement: SpritePlacement(
        offset: Offset(cellSize * 0.10, cellSize * -0.50),
        size: Size(cellSize * 0.75, cellSize * 1.25),
    ),
  );

  static const plantGrape2 = SpriteDefinition(
    source: Rect.fromLTWH(
        cellSize * 4, cellSize * 0,
        cellSize * 2, cellSize * 3,
    ),
    placement: SpritePlacement(
        offset: Offset(cellSize * 0.10, cellSize * -0.50),
        size: Size(cellSize * 0.75, cellSize * 1.25),
    ),
  );

  static const plantGrape3 = SpriteDefinition(
    source: Rect.fromLTWH(
        cellSize * 2, cellSize * 0,
        cellSize * 2, cellSize * 3,
    ),
    placement: SpritePlacement(
        offset: Offset(cellSize * 0.10, cellSize * -0.50),
        size: Size(cellSize * 0.75, cellSize * 1.25),
    ),
  );

  static const plantGrape4 = SpriteDefinition(
    source: Rect.fromLTWH(
        cellSize * 0, cellSize * 0,
        cellSize * 2, cellSize * 3,
    ),
    placement: SpritePlacement(
        offset: Offset(cellSize * 0.10, cellSize * -0.50),
        size: Size(cellSize * 0.75, cellSize * 1.25),
    ),
  );
}