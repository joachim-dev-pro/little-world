import 'dart:math';
import 'dart:ui';

import 'package:little_world/game/objects/components/renderable.dart';
import 'package:little_world/game/world/objects/game_object.dart';
import 'package:little_world/assets/sprites/sprite_definition.dart';

import 'package:little_world/assets/sprites/sprite_placement.dart';
import 'package:little_world/assets/sprites/environment/vegetation_sprites.dart';

import 'package:little_world/assets/game_assets.dart';


class Grass extends GameObject
    implements Renderable {

  static const SpritePlacement placement =
      SpritePlacement(
    offset: Offset.zero,
    size: Size(12, 12),
  );

  static final Random _random = Random();

  final SpriteDefinition sprite;

  Grass({
    required super.gridPosition,
  })  : sprite = VegetationSprites.grasses[
          _random.nextInt(VegetationSprites.grasses.length)
        ],
        super(
          spritePlacement: VegetationSprites.grassPlacement,
          category: GameObjectCategory.environment,
          isStatic: true,
        );

  @override
  void render(Canvas canvas, GameAssets assets) {
    assets.vegetationSheet.draw(
      canvas,
      source: sprite.source,
      //destination: bounds,
      destination: sprite.placement.getRect(
        Offset(bounds.left, bounds.top),
      ),
    );
  }
}