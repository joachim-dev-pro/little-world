import 'package:little_world/game/rendering/ground_layer.dart';

import 'game_map.dart';
import 'world_object_manager.dart';


class GameWorld {
  final GameMap map;
  final WorldObjectManager objects;
  final GroundLayer groundLayer;

  const GameWorld({
    required this.map,
    required this.objects,
    required this.groundLayer,
  });

  void dispose() => groundLayer.dispose();
}