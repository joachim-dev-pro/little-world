import 'package:flutter/material.dart';

import 'package:little_world/game/utils/grid_footprint.dart';
import 'package:little_world/game/utils/movement_direction.dart';
import 'package:little_world/game/utils/sprite_placement.dart';

import 'package:little_world/game/rendering/character/character_animation_data.dart';
import 'package:little_world/game/rendering/character/character_animation_type.dart';
import 'package:little_world/game/rendering/character/character_definition.dart';

class PlayerBoy {
  static const scale = 0.28;

  static const placement = SpritePlacement(
    offset: Offset(scale, -8 * scale),
    size: Size(48 * scale, 64 * scale),
  );

  static const definition = CharacterDefinition(
    name: 'PlayerBoy',
    spritePlacement: placement,

    collisionFootprint: GridFootprint(
      bounds: Rect.fromLTWH( 6, 4, 20, 9),
    ),

    renderScale: scale,

    animations: {
 
      // === IDLE ===
      CharacterAnimationType.idle: CharacterAnimationData(
        assetPath: 'assets/images/characters/UniLPC/Player_Boy.png',

        frameWidth: 48, frameHeight: 64,
        frameCount: 2, frameDurationMs: 150,
        
        marginX: 8,
        marginY: 8,
        spacingX: 16,

        pivotX: 24,
        pivotY: 56,
        //renderScale: 0.28,


        directionRows: {
          MovementDirection.down: 24,
          MovementDirection.right: 25,
          MovementDirection.up: 22,
          MovementDirection.left: 23,
        },
      ),

      // === RUN ===
      CharacterAnimationType.run: CharacterAnimationData(
        assetPath: 'assets/images/characters/UniLPC/Player_Boy.png',

        frameWidth: 48, frameHeight: 64,
        frameCount: 7, frameDurationMs: 100,
        //frameCount: 9, frameDurationMs: 100,
        
        marginX: 8,
        marginY: 8,
        spacingX: 16,

        pivotX: 24,
        pivotY: 56,
        //renderScale: 0.28,

        directionRows: {
          MovementDirection.down: 40,
          MovementDirection.right: 41,
          MovementDirection.up: 38,
          MovementDirection.left: 39,

          //MovementDirection.down: 10,
          //MovementDirection.right: 11,
          //MovementDirection.up: 8,
          //MovementDirection.left: 9,
        },
      ),

      // === INTERACT ===
      CharacterAnimationType.interact: CharacterAnimationData(
        assetPath: 'assets/images/characters/UniLPC/Player_Boy.png',

        frameWidth: 48, frameHeight: 64,
        frameCount: 6, frameDurationMs: 100,
        
        marginX: 8,
        marginY: 8,
        spacingX: 16,

        pivotX: 24,
        pivotY: 56,
        //renderScale: 0.28,

        directionRows: {
          MovementDirection.down: 14,
          MovementDirection.right: 15,
          MovementDirection.up: 12,
          MovementDirection.left: 13,
        },
      ),
    },
  );
}