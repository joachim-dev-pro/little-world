import 'package:flutter/material.dart';

import 'package:little_world/core/geometry/grid_footprint.dart';
import 'package:little_world/core/geometry/movement_direction.dart';
import 'package:little_world/assets/sprites/sprite_placement.dart';

import 'package:little_world/entities/characters/character_animation_data.dart';
import 'package:little_world/entities/characters/character_animation_type.dart';
import 'package:little_world/entities/characters/character_definition.dart';

class Jimmy {
  static const scale = 0.3;//.3;

  static const placement = SpritePlacement(
    offset: Offset(-8 * scale, -16 * scale),
    size: Size(64 * scale, 64 * scale),
  );

  static const definition = CharacterDefinition(
    name: 'Jimmy',
    spritePlacement: placement,

    collisionFootprint: GridFootprint(
      bounds: Rect.fromLTWH( 6, 4, 20, 9),
    ),

    renderScale: scale,

    animations: {
 
      // === IDLE ===
      CharacterAnimationType.idle: CharacterAnimationData(
        assetPath: 'assets/images/characters/jimmy/Jimmy.png',

        frameWidth: 64, frameHeight: 64,
        frameCount: 2, frameDurationMs: 175,
        
        marginX: 0,
        marginY: 0,
        spacingX: 0,

        pivotX: 0, //24,
        pivotY: 0, //56,
        //renderScale: 0.28,


        directionRows: {
          MovementDirection.down: 0,
          MovementDirection.up: 1,
          MovementDirection.left: 2,
          MovementDirection.right: 3,
        },
      ),

      // === RUN ===
      CharacterAnimationType.run: CharacterAnimationData(
        assetPath: 'assets/images/characters/jimmy/Jimmy.png',

        frameWidth: 64, frameHeight: 64,
        frameCount: 4, frameDurationMs: 100,
        //frameCount: 9, frameDurationMs: 100,
        
        marginX: 0,
        marginY: 0,
        spacingX: 0,

        pivotX: 0,
        pivotY: 0,
        //renderScale: 0.28,

        directionRows: {
          MovementDirection.down: 4,
          MovementDirection.up: 5,
          MovementDirection.left: 6,
          MovementDirection.right: 7,

          //MovementDirection.down: 10,
          //MovementDirection.right: 11,
          //MovementDirection.up: 8,
          //MovementDirection.left: 9,
        },
      ),

      // === INTERACT ===
      CharacterAnimationType.interact: CharacterAnimationData(
        assetPath: 'assets/images/characters/jimmy/Jimmy.png',

        frameWidth: 64, frameHeight: 64,
        frameCount: 2, frameDurationMs: 100,
        
        marginX: 0,
        marginY: 0,
        spacingX: 0,

        pivotX: 0,
        pivotY: 0,
        //renderScale: 0.28,

        directionRows: {
          MovementDirection.down: 0,
          MovementDirection.up: 1,
          MovementDirection.left: 2,
          MovementDirection.right: 3,
        },
      ),
    },
  );
}