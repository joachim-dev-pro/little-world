import 'dart:math';

import 'package:little_world/game/characters/loaded_character.dart';
import 'package:little_world/game/objects/categories/character/npc.dart';
import 'package:little_world/game/objects/categories/environment/grass.dart';
import 'package:little_world/game/objects/categories/environment/green_forest_tree.dart';
import 'package:little_world/game/objects/categories/environment/red_tree.dart';
import 'package:little_world/game/objects/game_object.dart';
import 'package:little_world/game/world/game_map.dart';
import 'package:little_world/game/world/game_world.dart';
import 'package:little_world/game/world/grid_position.dart';
import 'package:little_world/game/world/world_object_manager.dart';

import 'package:little_world/game/objects/categories/environment/green_tree.dart';


class WorldGeneration {

  static GameWorld createWorld({
    required LoadedCharacter triceratops,
    required LoadedCharacter bobDino,
  }) {
    final map = _createMap();

    final objects = WorldObjectManager()
      ..addAll(_createObjects())
      ..addAll(_generateGrasses(map))
      ..addAll(_createNpcs(triceratops, bobDino));
    
    return GameWorld(
      map: map,
      objects: objects,
    );
  }


  /// ===  MAP ===
  static GameMap _createMap() {
    return const GameMap(
      layout: [
          'pppppppppppggggggggggggggggggggpppppppppppppppppppp',
          'pppppppppggggggwwwwwwggggggggggpppppppppppppppppppp',
          'pppppppppggggggwwwwwwggggggggggpppppppppppppppppppp',
          'pppppppppggggggwwwwwwwwwwggggggpppppppppppppppppppp',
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
    GreenTree(gridPosition: const GridPosition(4, 2)),
    RedTree(gridPosition: const GridPosition(8, 2)),
    GreenTree(gridPosition: const GridPosition(18, 4)),
    GreenTree(gridPosition: const GridPosition(22, 6)),
    GreenForestTree(gridPosition: const GridPosition(2, 6)),
    GreenForestTree(gridPosition: const GridPosition(6, 10)),
    RedTree(gridPosition: const GridPosition(18, 8)),
    GreenForestTree(gridPosition: const GridPosition(26, 1)),
  ];



  /// === NPCS ===
  static List<GameObject> _createNpcs(
    LoadedCharacter triceratops,
    LoadedCharacter bobDino,
  ) {
    return [
      Npc(
        gridPosition: const GridPosition(10, 10),
        //character: triceratops,
        character: bobDino,
      ),

      Npc(
        gridPosition: const GridPosition(3, 10),
        character: bobDino,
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