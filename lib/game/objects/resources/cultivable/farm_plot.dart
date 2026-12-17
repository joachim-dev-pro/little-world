import 'dart:ui';

import 'package:little_world/game/assets/game_assets.dart';
import 'package:little_world/game/assets/sprites/ground/ground_sprites.dart';

import 'package:little_world/game/objects/components/collidable.dart';
import 'package:little_world/game/objects/components/renderable.dart';
import 'package:little_world/game/objects/resources/cultivable/cultivable_resource.dart';

import 'package:little_world/game/utils/grid_footprint.dart';
import 'package:little_world/game/utils/sprite_placement.dart';


class FarmPlot extends CultivableResource
    implements Collidable, Renderable {
  static const int tileSize = 16;

  /*
  static const SpritePlacement plantPlacement =
      SpritePlacement(
        offset: Offset(
          tileSize * 0.10,
          tileSize * -0.50,
          //-8, -32,
        ),
        size: Size(
          tileSize * .75,
          tileSize * 1.25,
          //32, 48,
        ),
      );
  */


  FarmPlot({
    required super.gridPosition,
  }) : super(
          spritePlacement: const SpritePlacement(
            offset: Offset.zero,
            size: Size(16, 16),
          ),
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
    // Parcelle agricole
    assets.groundSheet.draw(
      canvas,
      source: GroundSprites.plotSprite,
      destination: bounds,
    );

    // Plante
    final plantSprite = currentSprite;
    if (plantSprite == null) return;

    assets.vegetalResourcesSheet.draw(
      canvas,
      source: plantSprite.source,
      //destination: plantPlacement.getRect(position),
      destination: plantSprite.placement.getRect(Offset(bounds.left, bounds.top)),
    );
  }
}