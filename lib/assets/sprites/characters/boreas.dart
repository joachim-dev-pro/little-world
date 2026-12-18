import 'package:flutter/material.dart';

import 'package:little_world/core/geometry/grid_footprint.dart';
import 'package:little_world/core/geometry/movement_direction.dart';
import 'package:little_world/assets/sprites/sprite_placement.dart';

import 'package:little_world/entities/characters/character_animation_data.dart';
import 'package:little_world/entities/characters/character_animation_type.dart';
import 'package:little_world/entities/characters/character_definition.dart';

class Boreas {
  static const scale = 0.36;

  static const placement = SpritePlacement(
    offset: Offset(-8 * scale, -20 * scale),
    size: Size(64 * scale, 64 * scale),
  );


  static const animData = CharacterAnimationData(
    assetPath: 'assets/images/characters/Piskel/Boreas.png',

    frameWidth: 32, frameHeight: 32,
    frameCount: 6, frameDurationMs: 160,
        
    marginX: 0,
    marginY: 0,
    spacingX: 0,

    pivotX: 24,
    pivotY: 56,

    directionRows: {
      MovementDirection.down: 0,
      MovementDirection.up: 1,
      MovementDirection.right: 2,
      MovementDirection.left: 3,
    },
  );


  static const definition = CharacterDefinition(
    name: 'Boreas',
    spritePlacement: placement,

    collisionFootprint: GridFootprint(
      bounds: Rect.fromLTWH(4, 4, 8, 8),
    ),

    renderScale: scale,

    animations: {
 
      // === IDLE ===
      CharacterAnimationType.idle: animData,

      // === RUN ===
      CharacterAnimationType.run: animData,

      // === INTERACT ===
      CharacterAnimationType.interact: animData,
    },
  );
}