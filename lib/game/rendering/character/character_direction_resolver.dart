import 'dart:math' as math;
import 'dart:ui';

import 'character_direction.dart';


class CharacterDirectionResolver {
  static CharacterDirection fromVector(Offset direction) {
    if (direction == Offset.zero) {
      throw ArgumentError('Le vecteur de direction ne peut pas être nul.');
    }

    // Inversion de Y pour obtenir un angle mathématique classique.
    var angle = math.atan2(-direction.dy, direction.dx);

    if (angle < 0) {
      angle += 2 * math.pi;
    }

    // Découpage en huit secteurs de 45 degrés.
    final octant = (
      (angle / (math.pi / 4)).round()
    ) % 8;

    return switch (octant) {
      0 => CharacterDirection.right,
      1 => CharacterDirection.upRight,
      2 => CharacterDirection.up,
      3 => CharacterDirection.upLeft,
      4 => CharacterDirection.left,
      5 => CharacterDirection.downLeft,
      6 => CharacterDirection.down,
      7 => CharacterDirection.downRight,
      _ => CharacterDirection.down,
    };
  }
}