import 'dart:ui';

import 'package:little_world/game/objects/resources/harvestable/harvestable_resource.dart';
import 'package:little_world/game/objects/resources/harvestable/harvestable_stage.dart';
import 'package:little_world/game/objects/resources/resource_drop.dart';
import 'package:little_world/game/objects/components/collidable.dart';
import 'package:little_world/game/objects/components/renderable.dart';

import 'package:little_world/game/assets/sprites/environment/vegetation_sprites.dart';
import 'package:little_world/game/assets/game_assets.dart';

import 'package:little_world/game/items/game_items.dart';

import 'package:little_world/game/utils/grid_footprint.dart';
import 'package:little_world/game/utils/sprite_placement.dart';


class FlowerPinkResource extends HarvestableResource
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
          spritePlacement: VegetationSprites.flowerPink.placement,

          stages: const [
            HarvestableStage(
              sprite: VegetationSprites.flowerPink,
              actionLabel: 'Cueillir',
              drops: [
                ResourceDrop(
                  item: GameItems.berryPurple,
                  quantity: 3,
                ),
              ],
            ),

            HarvestableStage(
              sprite: VegetationSprites.flowerPinkStage2,
              actionLabel: 'Cueillir',
              drops: [
                ResourceDrop(
                  item: GameItems.stone,
                  quantity: 2,
                ),
              ],
            ),

            HarvestableStage(
              sprite: VegetationSprites.flowerPinkStage3,
              actionLabel: 'Cueillir',
              drops: [
                ResourceDrop(
                  item: GameItems.wood,
                  quantity: 4,
                ),
              ],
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

    final sprite = stages[currentStage].sprite;
    if (sprite == null) return;

    assets.vegetationSheet.draw(
      canvas,
      source: sprite.source,
      destination: sprite.placement.getRect(
        Offset(bounds.left, bounds.top),
      ),
    );
  }
}