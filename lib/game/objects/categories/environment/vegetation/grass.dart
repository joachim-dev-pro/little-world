import 'dart:math';
import 'dart:ui';

import 'package:little_world/game/objects/components/renderable.dart';
import 'package:little_world/game/objects/game_object.dart';

import 'package:little_world/game/world/sprite_placement.dart';
import 'package:little_world/game/srpite/environment/vegetation_sprites.dart';

import 'package:little_world/game/world/game_assets.dart';


class Grass extends GameObject implements Renderable {

  static const SpritePlacement placement =
      SpritePlacement(
    offset: Offset.zero,
    size: Size(12, 12),
  );

  static final Random _random = Random();

  final Rect sprite;

  Grass({
    required super.gridPosition,
  })  : sprite = VegetationSprites.grasses[
          _random.nextInt(VegetationSprites.grasses.length)
        ],
        super(
          spritePlacement: placement,
          category: GameObjectCategory.environment,
          isStatic: true,
        );

  @override
  void render(Canvas canvas, GameAssets assets) {
    assets.vegetationSheet.draw(
      canvas,
      source: sprite,
      destination: bounds,
    );
  }
}