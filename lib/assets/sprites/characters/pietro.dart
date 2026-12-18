import 'package:flutter/material.dart';
import 'package:little_world/core/geometry/grid_footprint.dart';
import 'package:little_world/core/geometry/movement_direction.dart';
import 'package:little_world/assets/sprites/sprite_placement.dart';

import '../../../entities/characters/character_animation_data.dart';
import '../../../entities/characters/character_animation_type.dart';
import '../../../entities/characters/character_definition.dart';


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
        //renderScale: 0.28,

        directionRows: {
          MovementDirection.down: 0,
          MovementDirection.right: 2,
          MovementDirection.up: 4,
          MovementDirection.left: 6,
        },
      ),

      // === RUN ===
      CharacterAnimationType.run: CharacterAnimationData(
        assetPath: 'assets/images/characters/pietro/Pietro_Run.png',

        frameWidth: 128, frameHeight: 128,
        frameCount: 16, frameDurationMs: 40,
        pivotX: 64, pivotY: 113,
        //renderScale: 0.28,

        directionRows: {
          MovementDirection.down: 0,
          MovementDirection.right: 2,
          MovementDirection.up: 4,
          MovementDirection.left: 6,
        },
      ),
    },
  );
}