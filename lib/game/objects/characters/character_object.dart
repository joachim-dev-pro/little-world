import 'dart:math' as math;
import 'dart:ui';

import 'package:little_world/game/rendering/character/character_animation_type.dart';
import 'package:little_world/game/rendering/character/loaded_character.dart';
import 'package:little_world/game/objects/game_object.dart';
import 'package:little_world/game/objects/components/collidable.dart';
import 'package:little_world/game/objects/components/renderable.dart';
import 'package:little_world/game/assets/game_assets.dart';
import 'package:little_world/game/utils/grid_footprint.dart';
import 'package:little_world/game/utils/movement_direction.dart';


abstract class CharacterObject extends GameObject
    implements Renderable, Collidable {

  final LoadedCharacter character;

  MovementDirection direction =
      MovementDirection.down;

  CharacterAnimationType currentAnimation =
      CharacterAnimationType.idle;

  int currentFrame = 0;
  double _animationTimer = 0;

  bool _isPlayingOnce = false;
  bool _animationFinished = false;

  bool get isPlayingOneShotAnimation =>
      _isPlayingOnce && !_animationFinished;
  
  bool get isOneShotAnimationFinished =>
      _isPlayingOnce && _animationFinished;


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


  // === Animation One Shot ===
  bool playAnimationOnce(CharacterAnimationType animation) {
    final data = character.getAnimation(animation);
    if (data == null) return false;

    currentAnimation = animation;
    currentFrame = 0;
    _animationTimer = 0;

    _isPlayingOnce = true;
    _animationFinished = false;

    return true;
  }
  

  // === Animation Loop ===
  void setAnimation(CharacterAnimationType animation) {
    if (currentAnimation == animation &&
        !_isPlayingOnce) {
          return;
        }

    currentAnimation = animation;
    currentFrame = 0;
    _animationTimer = 0;

    _isPlayingOnce = false;
    _animationFinished = false;
  }


  // === Update ===
  bool update(double deltaTime) {
    if (_animationFinished) return false;

    final animation = character.getAnimation(currentAnimation);
    if (animation == null) return false;

    final frameCount = animation.data.frameCount;
    if (frameCount <= 0) return false;

    final frameDuration = animation.data.frameDurationMs / 1000;
    if (frameDuration <= 0) return false;

    if (frameCount == 1 && !_isPlayingOnce) return false;

    _animationTimer += deltaTime;

    final previousFrame = currentFrame;

    while (_animationTimer >= frameDuration) {
      _animationTimer -= frameDuration;

      if (_isPlayingOnce) {
        if (currentFrame < frameCount - 1) {
          currentFrame++;
        } else {
          _animationFinished = true;
          break;
        }
      } else {
        currentFrame = (currentFrame + 1) % frameCount;
      }
    }

    return currentFrame != previousFrame ||
                          _animationFinished;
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