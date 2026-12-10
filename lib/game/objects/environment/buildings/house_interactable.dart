import 'dart:ui';

import 'package:little_world/game/objects/components/interactive.dart';
import 'package:little_world/game/objects/game_object.dart';
import 'package:little_world/game/objects/components/collidable.dart';
import 'package:little_world/game/objects/components/renderable.dart';

import 'package:little_world/game/assets/game_assets.dart';
import 'package:little_world/game/utils/grid_footprint.dart';
import 'package:little_world/game/utils/sprite_placement.dart';
import 'package:little_world/game/assets/sprites/environment/house_sprites.dart';


class HouseInteractable extends GameObject
    implements Collidable, Renderable, Interactive {

  static const int spriteCellSize = 16;
  static const double sizeCoef = spriteCellSize * 0.05;

  static const SpritePlacement placement =
      SpritePlacement(
        offset: Offset(
          spriteCellSize * 0,
          spriteCellSize * 0.5 * sizeCoef,
        ),
        size: Size(
          spriteCellSize * 5 * sizeCoef,
          spriteCellSize * 7 * sizeCoef,
        ),
      );


  HouseInteractable({
    required super.gridPosition,
  }) : super(
          spritePlacement: placement,
          category: GameObjectCategory.environment,
          isStatic: true,
        );


  @override
  GridFootprint get collisionFootprint =>
      const GridFootprint(
        bounds: Rect.fromLTWH(
          spriteCellSize * 0.5,
          spriteCellSize * 2.5,
          spriteCellSize * 3,
          spriteCellSize * 2,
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
    
    assets.houseSheet.draw(
      canvas,
      source: HouseSprites.completeHouse,
      destination: bounds,
    );
  }
}