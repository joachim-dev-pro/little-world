import 'package:little_world/game/characters/character_animation_data.dart';
import 'package:little_world/game/characters/character_animation_type.dart';


class CharacterDefinition {
  final String name;

  final Map<CharacterAnimationType, CharacterAnimationData> animations;

  const CharacterDefinition({
    required this.name,
    required this.animations,
  });

  CharacterAnimationData? getAnimation(CharacterAnimationType type) {
    return animations[type];
  }
}