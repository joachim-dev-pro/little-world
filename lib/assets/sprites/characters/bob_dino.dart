import 'package:flutter/rendering.dart';
import 'package:little_world/core/geometry/grid_footprint.dart';
import 'package:little_world/core/geometry/movement_direction.dart';
import 'package:little_world/assets/sprites/sprite_placement.dart';

import '../../../entities/characters/character_animation_data.dart';
import '../../../entities/characters/character_animation_type.dart';
import '../../../entities/characters/character_definition.dart';


class BobDino {
  static const definition = CharacterDefinition(
    name: 'BobDino',

    spritePlacement: SpritePlacement(
      offset: Offset(-2, -18),
      size: Size(20, 38),
    ),

    collisionFootprint: GridFootprint(
      bounds: Rect.fromLTWH(4, 2, 8, 12),
    ),

    animations: {
 
      /// === IDLE ===
      CharacterAnimationType.idle: CharacterAnimationData(
        assetPath: 'assets/images/characters/bob_dino/BobDino.png',

        frameWidth: 32, frameHeight: 64,
        frameCount: 6, frameDurationMs: 150,

        pivotX: 16, pivotY: 56,

        //renderScale: 1.0,

        directionRows: {
          MovementDirection.down: 1,
          MovementDirection.right: 1,
          MovementDirection.up: 3,
          MovementDirection.left: 1,
        },

        directionRotations: {
          MovementDirection.down: 0,
          MovementDirection.right: -90,
          MovementDirection.up: 0,
          MovementDirection.left: 90,
        },
      ),


      /// === RUN ===
      CharacterAnimationType.run: CharacterAnimationData(
        assetPath: 'assets/images/characters/bob_dino/BobDino.png',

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