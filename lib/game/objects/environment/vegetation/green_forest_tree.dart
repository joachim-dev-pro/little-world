import 'dart:ui';

import 'package:little_world/game/objects/game_object.dart';
import 'package:little_world/game/objects/components/collidable.dart';
import 'package:little_world/game/objects/components/renderable.dart';

import 'package:little_world/game/assets/game_assets.dart';
import 'package:little_world/game/utils/grid_footprint.dart';
import 'package:little_world/game/utils/sprite_placement.dart';
import 'package:little_world/game/assets/sprites/environment/vegetation_sprites.dart';


class GreenForestTree extends GameObject
    implements Collidable, Renderable {

  static const SpritePlacement placement =
      SpritePlacement(
        offset: Offset(-6, -8),
        size: Size(50, 50),
      );

  GreenForestTree({
    required super.gridPosition,
  }) : super(
          spritePlacement: placement,
          category: GameObjectCategory.environment,
          isStatic: true,
        );
        

  @override
  GridFootprint get collisionFootprint =>
      const GridFootprint(
        bounds: Rect.fromLTWH(4, 18, 24, 12),
      );


  @override
  void render(Canvas canvas, GameAssets assets) {
    assets.vegetationSheet.draw(
      canvas,
      source: VegetationSprites.greenForestTree,
      destination: bounds,
    );
  }
}