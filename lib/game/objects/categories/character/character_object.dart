import 'dart:math' as math;
import 'dart:ui';

import 'package:little_world/game/rendering/character/character_animation_type.dart';
import 'package:little_world/game/rendering/character/character_direction.dart';
import 'package:little_world/game/rendering/character/loaded_character.dart';
import 'package:little_world/game/objects/game_object.dart';
import 'package:little_world/game/objects/components/collidable.dart';
import 'package:little_world/game/objects/components/renderable.dart';
import 'package:little_world/game/world/game_assets.dart';
import 'package:little_world/game/world/grid_footprint.dart';


abstract class CharacterObject extends GameObject
    implements Renderable, Collidable {

  final LoadedCharacter character;

  CharacterDirection direction =
      CharacterDirection.down;

  CharacterAnimationType currentAnimation =
      CharacterAnimationType.idle;

    int currentFrame = 0;
    double _animationTimer = 0;


  CharacterObject({
    required super.gridPosition,
    required this.character,
  }) : super(
          spritePlacement: character.definition.spritePlacement,
          category: GameObjectCategory.character,
          isStatic: false,
        );

  
  @override
  GridFootprint get collisionFootprint =>
      character.definition.collisionFootprint;
  

  // === Animation ===

  void setAnimation(CharacterAnimationType animation) {
    if (currentAnimation == animation) return;

    currentAnimation = animation;
    currentFrame = 0;
    _animationTimer = 0;
  }


  bool update(double deltaTime) {
    final animation =
        character.getAnimation(currentAnimation);

    if (animation == null ||
        animation.data.frameCount <= 1) {
      currentFrame = 0;
      return false;
    }

    _animationTimer += deltaTime;

    final frameDuration =
        animation.data.frameDurationMs / 1000;

    final previousFrame = currentFrame;

    while (_animationTimer >= frameDuration) {
      _animationTimer -= frameDuration;

      currentFrame =
          (currentFrame + 1) % animation.data.frameCount;
    }

    return currentFrame != previousFrame;
  }



  // === RENDER ===
  
  @override
  void render(Canvas canvas, GameAssets assets) {
    final animation =
        character.getAnimation(currentAnimation);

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
}