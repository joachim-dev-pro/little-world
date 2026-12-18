import 'dart:ui';

import 'package:little_world/core/geometry/movement_direction.dart';

import '../../assets/sprites/sprite_sheet.dart';
import 'character_animation_data.dart';
import 'character_animation_type.dart';
import 'character_definition.dart';


class LoadedCharacterAnimation {
  final CharacterAnimationData data;
  final SpriteSheet sheet;

  const LoadedCharacterAnimation({
    required this.data,
    required this.sheet,
  });

  Rect getFrameRect(int frame, MovementDirection direction) {
    final row = data.directionRows[direction];

    if (row == null) {
      throw ArgumentError(
        'Direction $direction non disponible pour cette animation.',
      );
    }

    final safeFrame = frame % data.frameCount;

    final x = data.marginX +
        safeFrame * (data.frameWidth + data.spacingX);

    final y = data.marginY +
        row * (data.frameHeight + data.spacingY);

    return Rect.fromLTWH(
      x.toDouble(),
      y.toDouble(),
      data.frameWidth.toDouble(),
      data.frameHeight.toDouble(),
    );
  }
}


class LoadedCharacter {
  final CharacterDefinition definition;

  final Map<CharacterAnimationType, LoadedCharacterAnimation> animations;

  const LoadedCharacter({
    required this.definition,
    required this.animations,
  });

  LoadedCharacterAnimation? getAnimation(CharacterAnimationType type) {
    return animations[type];
  }
}