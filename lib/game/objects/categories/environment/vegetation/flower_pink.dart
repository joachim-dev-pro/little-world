import 'dart:ui';

import 'package:little_world/game/objects/components/interactive.dart';
import 'package:little_world/game/objects/game_object.dart';
import 'package:little_world/game/objects/components/collidable.dart';
import 'package:little_world/game/objects/components/renderable.dart';
import 'package:little_world/game/sprite/environment/vegetation_sprites.dart';

import 'package:little_world/game/world/game_assets.dart';
import 'package:little_world/game/world/grid_footprint.dart';
import 'package:little_world/game/world/sprite_placement.dart';


class FlowerPink extends GameObject
    implements Collidable, Renderable, Interactive {

  static const int spriteCellSize = 16;

  static const SpritePlacement placement =
      SpritePlacement(
        offset: Offset(
          spriteCellSize * 0.25,
          spriteCellSize * -0.25,
        ),
        size: Size(
          spriteCellSize * 0.5,
          spriteCellSize * 1,
        ),
      );


  FlowerPink({
    required super.gridPosition,
  }) : super(
          spritePlacement: placement,
          category: GameObjectCategory.resource,
          isStatic: true,
        );


  @override
  GridFootprint get collisionFootprint =>
      const GridFootprint(
        bounds: Rect.fromLTWH(
          spriteCellSize * 0.2,
          spriteCellSize * 0.2,
          spriteCellSize * 0.6,
          spriteCellSize * 0.6,
        ),
      );


  @override
  void interact(GameObject interactor) {
    if (!isActive) return;

    isActive = false;
  }


  @override
  void render(Canvas canvas, GameAssets assets) {
    if (!isActive) return;

    assets.vegetationSheet.draw(
      canvas,
      source: VegetationSprites.flowerPink,
      destination: bounds,
    );
  }
}