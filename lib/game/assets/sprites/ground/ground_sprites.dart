import 'dart:ui';


class GroundSprites {
  static const int tileSize = 16;

  // Convertit une position dans la grille en coordonnées
  // - column = colonne depuis la gauche
  // - row = ligne depuis le haut
  static Rect tile(int column, int row) {
    return Rect.fromLTWH(
      column * tileSize.toDouble(),
      row * tileSize.toDouble(),
      tileSize.toDouble(),
      tileSize.toDouble(),
    );
  }

  // ==============================
  // === FULL BASE ===
  // ==============================

    // - Grass
  static final Rect grass = tile(5, 1);
  static final Rect grassVariant1 = tile(5, 3);
  static final Rect grassVariant2 = tile(6, 3);
  static final Rect grassVariant3 = tile(7, 3);

    // - Dirt
  static final Rect dirt = tile(5, 8);
  static final Rect dirtVariant1 = tile(5, 10);
  static final Rect dirtVariant2 = tile(6, 10);
  static final Rect dirtVariant3 = tile(7, 10);

    // - Water
  static final Rect water = tile(5, 15);
  static final Rect waterVariant1 = tile(5, 17);
  static final Rect waterVariant2 = tile(6, 17);
  static final Rect waterVariant3 = tile(7, 17);


  // ==============================
  // === GRASS => DIRT ===
  // ==============================
  
    // - Border (ext: Grass)
  static final Rect gdBorderLeft = tile(1, 9);
  static final Rect gdBorderRight = tile(3, 9);
  static final Rect gdBorderTop = tile(2, 8);
  static final Rect gdBorderBottom = tile(2, 10);

    // - Exterior Corner (ext: Grass)
  static final Rect gdExtCornerTopL = tile(1, 8);
  static final Rect gdExtCornerTopR = tile(3, 8);
  static final Rect gdExtCornerBottomL = tile(1, 10);
  static final Rect gdExtCornerBottomR = tile(3, 10);

    // - Interior Corner (ext: Dirt)
  static final Rect gdIntCornerTopL = tile(1, 11);
  static final Rect gdIntCornerTopR = tile(2, 11);
  static final Rect gdIntCornerBottomL = tile(1, 12);
  static final Rect gdIntCornerBottomR = tile(2, 12);


  // ==============================
  // === GRASS => WATER ===
  // ==============================
  
    // - Border (ext: Grass)
  static final Rect gwBorderLeft = tile(1, 16);
  static final Rect gwBorderRight = tile(3, 16);
  static final Rect gwBorderTop = tile(2, 15);
  static final Rect gwBorderBottom = tile(2, 17);

    // - Exterior Corner (ext: Grass)
  static final Rect gwExtCornerTopL = tile(1, 15);
  static final Rect gwExtCornerTopR = tile(3, 15);
  static final Rect gwExtCornerBottomL = tile(1, 17);
  static final Rect gwExtCornerBottomR = tile(3, 17);

    // - Interior Corner (ext: Water)
  static final Rect gwIntCornerTopL = tile(1, 18);
  static final Rect gwIntCornerTopR = tile(2, 18);
  static final Rect gwIntCornerBottomL = tile(1, 19);
  static final Rect gwIntCornerBottomR = tile(2, 19);


  // ==============================
  // === WATER => DIRT ===
  // ==============================
  
    // - Border (ext: Water)
  static final Rect wdBorderLeft = tile(1, 23);
  static final Rect wdBorderRight = tile(3, 23);
  static final Rect wdBorderTop = tile(2, 22);
  static final Rect wdBorderBottom = tile(2, 24);

    // - Exterior Corner (ext: Water)
  static final Rect wdExtCornerTopL = tile(1, 22);
  static final Rect wdExtCornerTopR = tile(3, 22);
  static final Rect wdExtCornerBottomL = tile(1, 24);
  static final Rect wdExtCornerBottomR = tile(3, 24);

    // - Interior Corner (ext: Dirt)
  static final Rect wdIntCornerTopL = tile(4, 22);
  static final Rect wdIntCornerTopR = tile(5, 22);
  static final Rect wdIntCornerBottomL = tile(4, 23);
  static final Rect wdIntCornerBottomR = tile(5, 23);


  // === FARM PLOT ===
  static final Rect plotSprite = tile(15, 4);
}