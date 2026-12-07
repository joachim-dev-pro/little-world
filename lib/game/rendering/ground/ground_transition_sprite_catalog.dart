import 'dart:ui';

import '../sprite_sheet.dart';
import 'ground_transition_shape.dart';


class GroundTransitionSpriteCatalog {
  final SpriteSheet sheet;
  final Map<GroundTransitionShape, Rect> sprites;

  const GroundTransitionSpriteCatalog({
    required this.sheet,
    required this.sprites,
  });


  Rect? getSprite(GroundTransitionShape shape) {
    return sprites[shape];
  }
}