import 'dart:math';

import 'package:little_world/game/objects/categories/character/npc.dart';
///import 'package:little_world/game/objects/categories/environment/buildings/house.dart';
import 'package:little_world/game/objects/categories/environment/buildings/house_interactable.dart';
//import 'package:little_world/game/objects/categories/environment/vegetation/flower_pink.dart';
import 'package:little_world/game/objects/categories/environment/vegetation/grass.dart';
import 'package:little_world/game/objects/categories/environment/vegetation/green_forest_tree.dart';
import 'package:little_world/game/objects/categories/environment/vegetation/red_tree.dart';
import 'package:little_world/game/objects/categories/resource/flower_pink_resource.dart';
import 'package:little_world/game/objects/game_object.dart';
import 'package:little_world/game/rendering/ground/ground_normalizer.dart';
import 'package:little_world/game/world/game_assets.dart';
import 'package:little_world/game/world/game_map.dart';
import 'package:little_world/game/world/game_world.dart';
import 'package:little_world/game/world/grid_position.dart';
import 'package:little_world/game/world/world_object_manager.dart';

import 'package:little_world/game/objects/categories/environment/vegetation/green_tree.dart';


class WorldGeneration {

  static GameWorld createWorld(GameAssets assets) {
    final map = _createMap();
    GroundNormalizer.normalize(map);

    final objects = WorldObjectManager()
      ..addAll(_createObjects())
      ..addAll(_generateGrasses(map))
      ..addAll(_createNpcs(assets));
    
    return GameWorld(
      map: map,
      objects: objects,
    );
  }


  /// ===  MAP ===
  static GameMap _createMap() {
    return GameMap(
      layout: [
          'pppppppppppggggggggggggggggggggpppppppppppppppppppp',
          'pppppppppggggggwwwwwwggggggggggpppppppppppppppppppp',
          'pppppppppggggggwgggwwggggggggggpppppppppppppppppppp',
          'pppppppppggggggwgggwwwwwwggggggpppppppppppppppppppp',
          'pppppppppggggggwwwwwwwwwwggggggpppppppppppppppppppp',
          'pppppppppppggggggggggggggggggggpppppppppppppppppppp',
          'pppppppppppggggggggggggggggggggpppppppppppppppppppp',
          'pppppppppppgggppppppppppgggggggpppppppppppppppppppp',
          'pppppppppppggppggggggppggggggggpppppppppppppppppppp',
          'ppppppppppppppgggggggpggggppppppppppppppppppppppppp',
          'ppppppggppppppppppppppppppppppppppppppppppppppppppp',
          'ppppppgggppppppwwwwwwpppppppppppppppppppppppppppppp',
          'ppppggggpppppppwwwwwwpppppppppppppppppppppppppppppp',
          'pppppgggpppppppwwwwwwwwwwpppppppppppppppppppppppppp',
          'pppppppppppppppwwwwwwwwwwpppppppppppppppppppppppppp',
          'ppppppppppppppppppppppppppppppppppppppppppppppppppp',
          'ppppppppppppppppppppppppppppppppppppppppppppppppppp',
          'ppppppppppppppppppppppppppppppppppppppppppppppppppp',
        ],
    );
  }


  /// === OBJECTS ===
  static List<GameObject> _createObjects() => [

    // -- Trees --
    GreenTree(gridPosition: const GridPosition(3, 1)),
    RedTree(gridPosition: const GridPosition(7, 1)),

    GreenTree(gridPosition: const GridPosition(18, 4)),
    GreenTree(gridPosition: const GridPosition(22, 6)),
    GreenForestTree(gridPosition: const GridPosition(2, 7)),
    GreenForestTree(gridPosition: const GridPosition(6, 10)),
    RedTree(gridPosition: const GridPosition(18, 8)),
    GreenForestTree(gridPosition: const GridPosition(26, 1)),

    // -- Flowers --
    //FlowerPink(gridPosition: const GridPosition(10, 8)),
    FlowerPinkResource(gridPosition: const GridPosition(10, 8)),

    // -- Buildings --
    HouseInteractable(gridPosition: const GridPosition(11, 1)),
  ];



  /// === NPCS ===
  static List<GameObject> _createNpcs(
    GameAssets assets,
  ) {
    return [
      Npc(
        gridPosition: const GridPosition(3, 10),
        character: assets.bobDino,
      ),
    ];
  }



  /// === GRASS GENERATION ===
  static List<GameObject> _generateGrasses(GameMap map) {
    final random = Random();
    final grasses = <GameObject>[];

    const double spawnChance = 0.25;

    for (int y = 0; y < map.height; y++) {
      for (int x = 0; x < map.width; x++) {

        if (!map.isGrass(x, y)) continue;
        if (random.nextDouble() >= spawnChance) continue;

        grasses.add(
          Grass(
            gridPosition: GridPosition(x, y),
          ),
        );
      }
    }

    return grasses;
  }
}