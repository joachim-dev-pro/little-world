import 'dart:ui';


class VegetationSprites {
  static const int spriteCellSize = 16;

  // ===============
  // TREE
  // ===============
  static const Rect greenTree = Rect.fromLTWH(
    spriteCellSize * 0,
    spriteCellSize * 6,
    spriteCellSize * 3,
    spriteCellSize * 3,
  );

  static const Rect redTree = Rect.fromLTWH(
    spriteCellSize * 9,
    spriteCellSize * 6,
    spriteCellSize * 3,
    spriteCellSize * 3,
  );

  static const Rect greenForestTree = Rect.fromLTWH(
    spriteCellSize * 12,
    spriteCellSize * 5,
    spriteCellSize * 3,
    spriteCellSize * 3,
  );



  // ===============
  // GRASS
  // ===============

  static const List<Rect> grasses = [
    grass01, grass02, grass03, grass04,
    grass05, /*grass06,*/ grass07, grass08,
    /*grass09, grass10,*/ grass11, grass12,
  ];

  static const Rect grass01 = Rect.fromLTWH(
    spriteCellSize * 0,
    spriteCellSize * 9,
    spriteCellSize * 1,
    spriteCellSize * 1,
  );

  static const Rect grass02 = Rect.fromLTWH(
    spriteCellSize * 1,
    spriteCellSize * 9,
    spriteCellSize * 1,
    spriteCellSize * 1,
  );

  static const Rect grass03 = Rect.fromLTWH(
    spriteCellSize * 2,
    spriteCellSize * 9,
    spriteCellSize * 1,
    spriteCellSize * 1,
  );

  static const Rect grass04 = Rect.fromLTWH(
    spriteCellSize * 3,
    spriteCellSize * 9,
    spriteCellSize * 1,
    spriteCellSize * 1,
  );

  static const Rect grass05 = Rect.fromLTWH(
    spriteCellSize * 0,
    spriteCellSize * 10,
    spriteCellSize * 1,
    spriteCellSize * 1,
  );

  static const Rect grass06 = Rect.fromLTWH(
    spriteCellSize * 1,
    spriteCellSize * 10,
    spriteCellSize * 1,
    spriteCellSize * 1,
  );

  static const Rect grass07 = Rect.fromLTWH(
    spriteCellSize * 2,
    spriteCellSize * 10,
    spriteCellSize * 1,
    spriteCellSize * 1,
  );

  static const Rect grass08 = Rect.fromLTWH(
    spriteCellSize * 3,
    spriteCellSize * 10,
    spriteCellSize * 1,
    spriteCellSize * 1,
  );

  static const Rect grass09 = Rect.fromLTWH(
    spriteCellSize * 0,
    spriteCellSize * 11,
    spriteCellSize * 1,
    spriteCellSize * 1,
  );

  static const Rect grass10 = Rect.fromLTWH(
    spriteCellSize * 1,
    spriteCellSize * 11,
    spriteCellSize * 1,
    spriteCellSize * 1,
  );

  static const Rect grass11 = Rect.fromLTWH(
    spriteCellSize * 2,
    spriteCellSize * 11,
    spriteCellSize * 1,
    spriteCellSize * 1,
  );

  static const Rect grass12 = Rect.fromLTWH(
    spriteCellSize * 3,
    spriteCellSize * 11,
    spriteCellSize * 1,
    spriteCellSize * 1,
  );


  // ===============
  // FLOWERS
  // ===============

  static const Rect flowerPink = Rect.fromLTWH(
    spriteCellSize * 12,
    spriteCellSize * 10,
    spriteCellSize * 1,
    spriteCellSize * 2,
  );

  static const Rect flowerPinkStage2 = Rect.fromLTWH(
    spriteCellSize * 13,
    spriteCellSize * 10,
    spriteCellSize * 1,
    spriteCellSize * 2,
  );

  static const Rect flowerPinkStage3 = Rect.fromLTWH(
    spriteCellSize * 14,
    spriteCellSize * 10,
    spriteCellSize * 1,
    spriteCellSize * 2,
  );
}