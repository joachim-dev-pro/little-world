import 'dart:ui';


class WaterSprites {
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

  // === GROUND FULL === //
  static final Rect base = tile(2, 7+5);

  // === BORDER SIMPLE === //
  static final Rect borderRight = tile(4, 7+5);
  static final Rect borderLeft = tile(0, 7+5);
  static final Rect borderTop = tile(2, 5+5);
  static final Rect borderBottom = tile(2, 9+5);

  // === BORDER DOUBLE === //
  static final Rect borderTopRight = tile(3, 5+5);
  static final Rect borderTopLeft = tile(1, 5+5);
  static final Rect borderBottomRight = tile(3, 9+5);
  static final Rect borderBottomLeft = tile(1, 9+5);

  // === CORNER === //
  static final Rect cornerTopRight = tile(3, 6+5);
  static final Rect cornerTopLeft = tile(1, 6+5);
  static final Rect cornerBottomRight = tile(3, 8+5);
  static final Rect cornerBottomLeft = tile(1, 8+5);
}