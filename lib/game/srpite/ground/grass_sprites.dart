import 'dart:ui';


class GrassSprites {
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

  // === GRASS FULL === //
  //static final Rect base1 = tile(5, 0);
  //static final Rect base2 = tile(6, 0);
  //static final Rect base3 = tile(7, 0);
  //static final Rect base4 = tile(8, 0);
  static final Rect base1 = tile(1, 10);
  static final Rect base2 = tile(1, 10);
  static final Rect base3 = tile(1, 10);

  static final List<Rect> baseVariants
      = [base1, base2, base3, /*base4*/];

  // === BORDER SIMPLE === //
  static final Rect borderRight = tile(4, 7);
  static final Rect borderLeft = tile(0, 7);
  static final Rect borderTop = tile(2, 5);
  static final Rect borderBottom = tile(2, 9);

  // === BORDER DOUBLE === //
  static final Rect borderTopRight = tile(3, 5);
  static final Rect borderTopLeft = tile(1, 5);
  static final Rect borderBottomRight = tile(4, 8);
  static final Rect borderBottomLeft = tile(0, 8);

  // === CORNER === //
  static final Rect cornerTopRight = tile(3, 6);
  static final Rect cornerTopLeft = tile(1, 6);
  static final Rect cornerBottomRight = tile(3, 8);
  static final Rect cornerBottomLeft = tile(1, 8);
}