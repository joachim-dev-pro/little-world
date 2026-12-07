import 'dart:ui';
import 'package:little_world/game/world/tile.dart';

import '../sprite_sheet.dart';

class GroundOverlay {
  final TileType source;
  final TileType target;
  final TileType baseType;

  final SpriteSheet sheet;
  final Rect sprite;

  const GroundOverlay({
    required this.source,
    required this.target,
    required this.baseType,
    required this.sheet,
    required this.sprite,
  });
}