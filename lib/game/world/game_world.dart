import 'game_map.dart';
import 'world_object_manager.dart';


class GameWorld {
  final GameMap map;
  final WorldObjectManager objects;

  const GameWorld({
    required this.map,
    required this.objects,
  });
}