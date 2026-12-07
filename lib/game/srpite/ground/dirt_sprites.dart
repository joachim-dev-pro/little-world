import 'dart:ui';


class DirtSprites {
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
  static final Rect base = tile(11, 10);

  // === BORDER SIMPLE === //
  static final Rect borderRight = tile(14, 2);
  static final Rect borderLeft = tile(10, 2);
  static final Rect borderTop = tile(12, 0);
  static final Rect borderBottom = tile(12, 4);

  // === BORDER DOUBLE === //
  static final Rect borderTopRight = tile(13, 0);
  static final Rect borderTopLeft = tile(11, 0);
  static final Rect borderBottomRight = tile(13, 4);
  static final Rect borderBottomLeft = tile(11, 4);

  // === CORNER === //
  static final Rect cornerTopRight = tile(13, 1);
  static final Rect cornerTopLeft = tile(11, 1);
  static final Rect cornerBottomRight = tile(13, 3);
  static final Rect cornerBottomLeft = tile(11, 3);
}