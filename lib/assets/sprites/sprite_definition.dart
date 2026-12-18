import 'dart:ui';
import 'package:little_world/assets/sprites/sprite_placement.dart';


class SpriteDefinition {
  final Rect source;
  final SpritePlacement placement;

  const SpriteDefinition({
    required this.source,
    required this.placement,
  });
}