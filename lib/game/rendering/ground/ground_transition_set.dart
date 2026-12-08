// ======================================================

  // Défini les 12 sprites de transition

  // Sélectionne le bon sprite

// ======================================================




import 'dart:ui';
import 'package:little_world/game/rendering/ground/ground_constants.dart';


class TransitionSet {
  TransitionSet({
    required this.borderTop,
    required this.borderBottom,
    required this.borderLeft,
    required this.borderRight,
    required this.extTopL,
    required this.extTopR,
    required this.extBottomL,
    required this.extBottomR,
    required this.intTopL,
    required this.intTopR,
    required this.intBottomL,
    required this.intBottomR,
  });

  
  final Rect borderTop, borderBottom, borderLeft, borderRight;
  final Rect extTopL, extTopR, extBottomL, extBottomR;
  final Rect intTopL, intTopR, intBottomL, intBottomR;
 
  /// [sides] : côtés où se trouve le terrain bas.
  /// [diagonals] : diagonales où se trouve le terrain bas.
  /// Retourne null si aucun sprite ne correspond.
  Rect? pick(int sides, int diagonals) => switch (sides) {
        // 2 côtés adjacents → coin intérieur (le terrain bas entoure le coin)
        Side.northWest => intTopL,
        Side.northEast => intTopR,
        Side.southWest => intBottomL,
        Side.southEast => intBottomR,
 
        // 1 côté → bordure (nommée selon sa place dans l'anneau 3×3)
        Side.west => borderRight,
        Side.east => borderLeft,
        Side.north => borderBottom,
        Side.south => borderTop,
 
        // Aucun côté → coin extérieur si une seule diagonale touche
        0 => switch (diagonals) {
            Diagonal.northWest => extBottomR,
            Diagonal.northEast => extBottomL,
            Diagonal.southWest => extTopR,
            Diagonal.southEast => extTopL,
            _ => null,
          },
 
        // Côtés opposés, 3 ou 4 côtés : pas de sprite
        _ => null,
      };
}