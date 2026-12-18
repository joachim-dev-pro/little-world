import 'dart:ui';

import 'package:little_world/game/world/objects/game_object.dart';
import 'package:little_world/game/objects/components/collidable.dart';
import 'package:little_world/game/objects/components/renderable.dart';

import 'package:little_world/assets/game_assets.dart';
import 'package:little_world/assets/sprites/environment/vegetation_sprites.dart';

import 'package:little_world/core/geometry/grid_footprint.dart';
import 'package:little_world/assets/sprites/sprite_definition.dart';


class GreenForestTree extends GameObject
    implements Collidable, Renderable {
    
  static const SpriteDefinition sprite =
      VegetationSprites.greenForestTree;

  GreenForestTree({
    required super.gridPosition,
  }) : super(
          spritePlacement: sprite.placement,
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
      source: sprite.source,
      destination: bounds,
    );
  }
}