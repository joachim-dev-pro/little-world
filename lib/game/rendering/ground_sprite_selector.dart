import 'dart:ui';

import 'ground_overlay.dart';

import '../world/tile.dart';
import '../world/sprites/ground/grass_sprites.dart';
import '../world/sprites/ground/dirt_sprites.dart';
import '../world/sprites/ground/water_sprites.dart';


class GroundSpriteSelector {

  static Rect? getBaseSprite(
    TileType type,
    int x, int y, {
    //required bool hasBorder,
    GroundOverlay? overlay,
  }) {
    final baseType = overlay?.baseType ?? type;

    switch (baseType) {

      case TileType.grass:
        //if (hasBorder)
        //  { return DirtSprites.base; }
        return _getVariant(GrassSprites.baseVariants, x, y);

      case TileType.dirt:
        return DirtSprites.base;

      case TileType.water:
        return WaterSprites.base;
    }
  }


  static Rect? _getVariant(
    List<Rect> variants,
    int x, int y,
  ) {
    if (variants.isEmpty) return null;

    final index = (x * 3 + y * 7) % variants.length;
    return variants[index];
  }
}