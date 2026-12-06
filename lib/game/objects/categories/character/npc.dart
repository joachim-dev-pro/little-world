import 'dart:math' as math;
import 'dart:ui';

import 'package:little_world/game/characters/character_animation_type.dart';
import 'package:little_world/game/characters/character_direction.dart';
import 'package:little_world/game/characters/loaded_character.dart';
import 'package:little_world/game/objects/components/collidable.dart';
import 'package:little_world/game/objects/components/renderable.dart';
import 'package:little_world/game/objects/categories/character/character_object.dart';
import 'package:little_world/game/rendering/game_assets.dart';
import 'package:little_world/game/world/grid_footprint.dart';


class Npc extends CharacterObject
    /*implements Renderable, Collidable*/ {

  /*
  final LoadedCharacter character;

  CharacterDirection direction = CharacterDirection.down;

  int currentFrame = 0;
  double _animationTimer = 0;
  */

  Npc({
    required super.gridPosition,
    required super.character,
  }) /*: super(
          spritePlacement: character.definition.spritePlacement,
        )*/;

  /*
  @override
  GridFootprint get collisionFootprint =>
      character.definition.collisionFootprint;


  // === UPDATE ===
  void update(double deltaTime) {
    final animation = character.getAnimation(CharacterAnimationType.idle);
    if (animation == null || animation.data.frameCount <= 1) return;

    _animationTimer += deltaTime;

    final frameDuration = animation.data.frameDurationMs / 1000;

    while (_animationTimer >= frameDuration) {
      _animationTimer -= frameDuration;

      currentFrame = (currentFrame + 1) % animation.data.frameCount;
    }
  }


  // === RENDER ===
  @override
  void render(Canvas canvas, GameAssets assets) {
    final animation = character.getAnimation(
      CharacterAnimationType.idle,
    );

    if (animation == null) return;

    final data = animation.data;

    final source = animation.getFrameRect(
      currentFrame,
      direction,
    );

    final destination = bounds;
    final rotation = data.directionRotations[direction] ?? 0;

    canvas.save();

    canvas.translate(
      destination.center.dx,
      destination.center.dy,
    );

    canvas.rotate(rotation * math.pi / 180);

    final rotationDestination = Rect.fromCenter(
      center: Offset.zero,
      width: destination.width,
      height: destination.height,
    );
    

    animation.sheet.draw(
      canvas,
      source: source,
      destination: rotationDestination,
    );

    canvas.restore();
  }
  */
}