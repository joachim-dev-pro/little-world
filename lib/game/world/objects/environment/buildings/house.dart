import 'dart:ui';

import 'package:little_world/game/world/objects/game_object.dart';
import 'package:little_world/game/objects/components/collidable.dart';
import 'package:little_world/game/objects/components/renderable.dart';

import 'package:little_world/assets/game_assets.dart';
import 'package:little_world/assets/sprites/environment/house_sprites.dart';

import 'package:little_world/core/geometry/grid_footprint.dart';
import 'package:little_world/assets/sprites/sprite_definition.dart';


class House extends GameObject
    implements Collidable, Renderable {

  static const int cellSize = 16;
  
  static const SpriteDefinition sprite =
      HouseSprites.completeHouse;


  House({
    required super.gridPosition,
  }) : super(
          spritePlacement: sprite.placement,
          category: GameObjectCategory.environment,
          isStatic: true,
        );


  @override
  GridFootprint get collisionFootprint =>
      const GridFootprint(
        bounds: Rect.fromLTWH(
          cellSize * 0.5,
          cellSize * 2.5,
          cellSize * 3,
          cellSize * 2,
        ),
      );


  @override
  void render(Canvas canvas, GameAssets assets) {
    assets.houseSheet.draw(
      canvas,
      source: sprite.source,
      destination: bounds,
    );
  }
}