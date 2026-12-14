import 'dart:ui';

import 'package:little_world/game/assets/game_assets.dart';
import 'package:little_world/game/assets/sprites/environment/vegetation_sprites.dart';
import 'package:little_world/game/assets/sprites/ground/ground_sprites.dart';
import 'package:little_world/game/items/game_items.dart';
import 'package:little_world/game/objects/components/collidable.dart';
import 'package:little_world/game/objects/components/renderable.dart';
import 'package:little_world/game/objects/resources/cultivable/cultivable_resource.dart';
import 'package:little_world/game/objects/resources/cultivable/cultivation_step.dart';
import 'package:little_world/game/objects/resources/resource_drop.dart';
import 'package:little_world/game/utils/grid_footprint.dart';
import 'package:little_world/game/utils/sprite_placement.dart';


class FarmPlot extends CultivableResource
    implements Collidable, Renderable {
  static const int tileSize = 16;

  // Position et taille de la plante par rapport à la parcelle.
  /*
  static const SpritePlacement plantPlacement = SpritePlacement(
    offset: Offset(0, -8),
    size: Size(16, 24),
  );
  */

  static const SpritePlacement plantPlacement =
      SpritePlacement(
        offset: Offset(
          tileSize * 0.24,
          tileSize * -0.36,
        ),
        size: Size(
          tileSize * 0.5,
          tileSize * 1,
        ),
      );

  FarmPlot({
    required super.gridPosition,
  }) : super(
          spritePlacement: const SpritePlacement(
            offset: Offset.zero,
            size: Size(16, 16),
          ),
          initialSprite: null,
          steps: [
            CultivationStep(
              actionLabel: 'Planter',
              requiredItem: GameItems.seed,
              sprite: VegetationSprites.flowerPinkStage3,
            ),
            CultivationStep(
              actionLabel: 'Arroser',
              duration: Duration(seconds: 30),
              sprite: VegetationSprites.flowerPinkStage2,
            ),
            CultivationStep(
              actionLabel: 'Arroser',
              duration: Duration(seconds: 30),
              sprite: VegetationSprites.flowerPink,
            ),
            CultivationStep(
              actionLabel: 'Récolter',
              drops: [
                ResourceDrop(
                  item: GameItems.berry,
                  quantity: 3,
                ),
              ],
            ),
          ],
        );

  @override
  GridFootprint get collisionFootprint => const GridFootprint(
        bounds: Rect.fromLTWH(
          tileSize * 0.2,
          tileSize * 0.2,
          tileSize * 0.6,
          tileSize * 0.6,
        ),
      );

  @override
  void render(Canvas canvas, GameAssets assets) {
    // Parcelle agricole.
    assets.groundSheet.draw(
      canvas,
      source: GroundSprites.plotSprite,
      destination: bounds,
    );

    // Plante.
    final plantSprite = currentSprite;
    if (plantSprite == null) return;

    assets.vegetationSheet.draw(
      canvas,
      source: plantSprite,
      destination: plantPlacement.getRect(position),
    );
  }
}