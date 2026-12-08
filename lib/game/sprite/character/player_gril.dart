import 'package:flutter/material.dart';
import 'package:little_world/game/world/grid_footprint.dart';
import 'package:little_world/game/world/sprite_placement.dart';

import '../../rendering/character/character_animation_data.dart';
import '../../rendering/character/character_animation_type.dart';
import '../../rendering/character/character_definition.dart';
import '../../rendering/character/character_direction.dart';


class PlayerGirl {
  static const definition = CharacterDefinition(
    name: 'PlayerGirl',
    
    spritePlacement: SpritePlacement(
      offset: Offset(
        6 - 24 * 0.28 ,
        12 - 56 * 0.28,
      ),
      size: Size(
        48 * 0.28,
        64 * 0.28,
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
        assetPath: 'assets/images/characters/UniLPC/Player_Girl.png',

        frameWidth: 48, frameHeight: 64,
        frameCount: 2, frameDurationMs: 150,
        
        marginX: 8,
        marginY: 8,
        spacingX: 16,

        pivotX: 24,
        pivotY: 56,
        renderScale: 0.28,


        directionRows: {
          CharacterDirection.down: 24,
          CharacterDirection.downRight: 25,
          CharacterDirection.right: 25,
          CharacterDirection.upRight: 25,
          CharacterDirection.up: 22,
          CharacterDirection.upLeft: 23,
          CharacterDirection.left: 23,
          CharacterDirection.downLeft: 23,
        },
      ),

      // === RUN ===
      CharacterAnimationType.run: CharacterAnimationData(
        assetPath: 'assets/images/characters/UniLPC/Player_Girl.png',

        frameWidth: 48, frameHeight: 64,
        frameCount: 7, frameDurationMs: 100,
        
        marginX: 8,
        marginY: 8,
        spacingX: 16,

        pivotX: 24,
        pivotY: 56,
        renderScale: 0.28,

        directionRows: {
          CharacterDirection.down: 40,
          CharacterDirection.downRight: 41,
          CharacterDirection.right: 41,
          CharacterDirection.upRight: 41,
          CharacterDirection.up: 38,
          CharacterDirection.upLeft: 39,
          CharacterDirection.left: 39,
          CharacterDirection.downLeft: 39,
        },
      ),
    },
  );
}