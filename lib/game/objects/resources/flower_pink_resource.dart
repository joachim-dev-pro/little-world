import 'dart:ui';

import 'package:little_world/game/items/game_items.dart';
import 'package:little_world/game/objects/resources/resource_drop.dart';
import 'package:little_world/game/objects/resources/resource_object.dart';
import 'package:little_world/game/objects/game_object.dart';
import 'package:little_world/game/objects/components/collidable.dart';
import 'package:little_world/game/objects/components/renderable.dart';
import 'package:little_world/game/assets/sprites/environment/vegetation_sprites.dart';

import 'package:little_world/game/assets/game_assets.dart';
import 'package:little_world/game/utils/grid_footprint.dart';
import 'package:little_world/game/utils/sprite_placement.dart';


class FlowerPinkResource extends ResourceObject
    implements Collidable, Renderable {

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


  FlowerPinkResource({
    required super.gridPosition,
  }) : super(
          spritePlacement: placement,
          category: GameObjectCategory.resource,
          isStatic: true,
          drops: const [
            ResourceDrop(
              item: GameItems.berry,
              quantity: 3,
            ),
          ],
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
  void render(Canvas canvas, GameAssets assets) {
    if (!isActive) return;

    assets.vegetationSheet.draw(
      canvas,
      source: VegetationSprites.flowerPink,
      destination: bounds,
    );
  }
}