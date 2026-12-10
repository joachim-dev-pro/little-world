//import 'package:little_world/game/objects/game_object.dart';
import 'package:little_world/game/world/grid_footprint.dart';

abstract interface class Collidable /*implements GameObject*/ {
  GridFootprint get collisionFootprint;
}