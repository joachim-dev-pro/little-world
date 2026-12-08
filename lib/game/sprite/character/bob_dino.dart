import 'package:flutter/rendering.dart';
import 'package:little_world/game/world/grid_footprint.dart';
import 'package:little_world/game/world/sprite_placement.dart';

import '../../rendering/character/character_animation_data.dart';
import '../../rendering/character/character_animation_type.dart';
import '../../rendering/character/character_definition.dart';
import '../../rendering/character/character_direction.dart';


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

        renderScale: 1.0,

        directionRows: {
          CharacterDirection.down: 1,
          CharacterDirection.downRight: 1,  // rotation 45°
          CharacterDirection.right: 1,      // rotation 90°
          CharacterDirection.upRight: 3,    // rotation 45°
          CharacterDirection.up: 3,
          CharacterDirection.upLeft: 3,     // rotation 45°
          CharacterDirection.left: 1,       // rotation 90°
          CharacterDirection.downLeft: 1,   // rotation 45]
        },

        directionRotations: {
          CharacterDirection.down: 0,
          CharacterDirection.downRight: -45,  // rotation 45°
          CharacterDirection.right: -90,      // rotation 90°
          CharacterDirection.upRight: 45,    // rotation 45°
          CharacterDirection.up: 0,
          CharacterDirection.upLeft: -45,     // rotation 45°
          CharacterDirection.left: 90,       // rotation 90°
          CharacterDirection.downLeft: 45,   // rotation 45]
        },
      ),


      /// === RUN ===
      CharacterAnimationType.run: CharacterAnimationData(
        assetPath: 'assets/images/characters/bob_dino/BobDino.png',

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