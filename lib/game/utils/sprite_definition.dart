import 'dart:ui';
import 'package:little_world/game/utils/sprite_placement.dart';


class SpriteDefinition {
  final Rect source;
  final SpritePlacement placement;

  const SpriteDefinition({
    required this.source,
    required this.placement,
  });
}