import 'dart:ui';

import 'package:little_world/game/world/grid_position.dart';
import 'package:little_world/game/world/sprite_placement.dart';


enum GameObjectCategory {
  environment,
  character,
  resource,
  item,
}


abstract class GameObject {
  GridPosition gridPosition;
  final SpritePlacement spritePlacement;

  final GameObjectCategory category;
  final bool isStatic;

  bool isActive = true;

  GameObject({
    required this.gridPosition,
    required this.spritePlacement,
    required this.category,
    this.isStatic = true,
  });

  Offset get position => gridPosition.pixels;

  Rect get bounds => spritePlacement.getRect(position);

  double get depth => bounds.bottom;
}