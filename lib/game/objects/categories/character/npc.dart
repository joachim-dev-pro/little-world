import 'dart:ui';

import 'package:little_world/game/characters/character_animation_type.dart';
import 'package:little_world/game/characters/character_direction.dart';
import 'package:little_world/game/characters/loaded_character.dart';
import 'package:little_world/game/objects/components/collidable.dart';
import 'package:little_world/game/objects/components/renderable.dart';
import 'package:little_world/game/objects/categories/character/character_object.dart';
import 'package:little_world/game/rendering/game_assets.dart';
import 'package:little_world/game/world/grid_footprint.dart';
import 'package:little_world/game/world/sprite_placement.dart';


class Npc extends CharacterObject
    implements Renderable, Collidable {

  final LoadedCharacter character;

  CharacterDirection direction = CharacterDirection.down;

  int currentFrame = 0;
  double _animationTimer = 0;

  static const SpritePlacement placement =
    SpritePlacement(
      offset: Offset(-8, -21),
      size: Size(48, 48),
    );

  Npc({
    required super.gridPosition,
    required this.character,
  }) : super(spritePlacement: placement);


  @override
  GridFootprint get collisionFootprint =>
      const GridFootprint(
        bounds: Rect.fromLTWH(6, 4, 20, 9),
      );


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
    final animation = character.getAnimation(CharacterAnimationType.idle);
    if (animation == null) return;

    final source = animation.getFrameRect(
      currentFrame,
      direction,
    );

    animation.sheet.draw(
      canvas,
      source: source,
      destination: bounds,
    );
  }
}