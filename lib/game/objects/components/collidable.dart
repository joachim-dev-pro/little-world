//import 'package:little_world/game/objects/game_object.dart';
import 'package:little_world/game/utils/grid_footprint.dart';

abstract interface class Collidable {
  GridFootprint get collisionFootprint;
}