import 'package:flutter/material.dart';
import 'package:little_world/game/world/grid_footprint.dart';
import 'package:little_world/game/world/sprite_placement.dart';

import '../../rendering/character/character_animation_data.dart';
import '../../rendering/character/character_animation_type.dart';
import '../../rendering/character/character_definition.dart';
import '../../rendering/character/character_direction.dart';


class Pietro {
  static const definition = CharacterDefinition(
    name: 'Pietro',
    
    spritePlacement: SpritePlacement(
      offset: Offset(
        6 - 64 * 0.28,
        12 - 113 * 0.28,
      ),
      size: Size(
        128 * 0.28,
        128 * 0.28,
      ),
    ),

    collisionFootprint: GridFootprint(
      bounds: Rect.fromLTWH(
        6, 4,
        20, 9,
      ),
    ),

    animations: {
 
      // === IDLE ===
      CharacterAnimationType.idle: CharacterAnimationData(
        assetPath: 'assets/images/characters/pietro/Pietro_Idle.png',

        frameWidth: 128, frameHeight: 128,
        frameCount: 16, frameDurationMs: 60,
        pivotX: 64, pivotY: 113,
        renderScale: 0.28,

        directionRows: {
          CharacterDirection.down: 0,
          CharacterDirection.downRight: 1,
          CharacterDirection.right: 2,
          CharacterDirection.upRight: 3,
          CharacterDirection.up: 4,
          CharacterDirection.upLeft: 5,
          CharacterDirection.left: 6,
          CharacterDirection.downLeft: 7,
        },
      ),

      // === RUN ===
      CharacterAnimationType.run: CharacterAnimationData(
        assetPath: 'assets/images/characters/pietro/Pietro_Run.png',

        frameWidth: 128, frameHeight: 128,
        frameCount: 16, frameDurationMs: 40,
        pivotX: 64, pivotY: 113,
        renderScale: 0.28,

        directionRows: {
          CharacterDirection.down: 0,
          CharacterDirection.downRight: 1,
          CharacterDirection.right: 2,
          CharacterDirection.upRight: 3,
          CharacterDirection.up: 4,
          CharacterDirection.upLeft: 5,
          CharacterDirection.left: 6,
          CharacterDirection.downLeft: 7,
        },
      ),
    },
  );
}