import 'package:little_world/game/rendering/character/character_animation_data.dart';
import 'package:little_world/game/rendering/character/character_animation_type.dart';
import 'package:little_world/game/utils/grid_footprint.dart';
import 'package:little_world/game/utils/sprite_placement.dart';


class CharacterDefinition {
  final String name;
  final SpritePlacement spritePlacement;
  final GridFootprint collisionFootprint;
  final double renderScale;

  final Map<CharacterAnimationType, CharacterAnimationData> animations;

  const CharacterDefinition({
    required this.name,
    required this.spritePlacement,
    required this.collisionFootprint,
    this.renderScale = 1.0,
    required this.animations,
  });


  CharacterAnimationData? getAnimation(
    CharacterAnimationType type,
  ) {
    return animations[type];
  }
}