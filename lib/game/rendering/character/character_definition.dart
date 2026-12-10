import 'package:little_world/game/rendering/character/character_animation_data.dart';
import 'package:little_world/game/rendering/character/character_animation_type.dart';
import 'package:little_world/game/utils/grid_footprint.dart';
import 'package:little_world/game/utils/sprite_placement.dart';


class CharacterDefinition {
  final String name;

  final Map<CharacterAnimationType, CharacterAnimationData> animations;

  final SpritePlacement spritePlacement;
  final GridFootprint collisionFootprint;

  const CharacterDefinition({
    required this.name,
    required this.animations,
    required this.spritePlacement,
    required this.collisionFootprint,
  });


  CharacterAnimationData? getAnimation(
    CharacterAnimationType type,
  ) {
    return animations[type];
  }
}