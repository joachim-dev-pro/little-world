import 'dart:math';

import 'package:little_world/game/rendering/ground_layer.dart';
import 'package:little_world/game/systems/dialogue/dialogue.dart';
import 'package:little_world/game/systems/dialogue/dialogue_choice.dart';
import 'package:little_world/game/systems/dialogue/dialogue_line.dart';
import 'package:little_world/game/world/objects/characters/npc/npc.dart';
import 'package:little_world/game/world/objects/environment/buildings/house.dart';
import 'package:little_world/game/world/objects/environment/vegetation/grass.dart';
import 'package:little_world/game/world/objects/environment/vegetation/green_forest_tree.dart';
import 'package:little_world/game/world/objects/environment/vegetation/red_tree.dart';
import 'package:little_world/farming/farm_plot.dart';
import 'package:little_world/game/objects/resources/harvestable/flower_pink_resource.dart';
import 'package:little_world/game/world/objects/game_object.dart';
import 'package:little_world/game/world/terrain/ground_normalizer.dart';
import 'package:little_world/assets/game_assets.dart';
import 'package:little_world/game/world/game_map.dart';
import 'package:little_world/game/world/game_world.dart';
import 'package:little_world/core/geometry/grid_position.dart';
import 'package:little_world/game/world/terrain/ground_resolver.dart';
import 'package:little_world/game/world/world_object_manager.dart';

import 'package:little_world/game/world/objects/environment/vegetation/green_tree.dart';


class WorldGeneration {

  static GameWorld createWorld(GameAssets assets) {
    final map = _createMap();
    GroundNormalizer.normalize(map);

    final objects = WorldObjectManager()
      ..addAll(_createObjects())
      ..addAll(_generateGrasses(map))
      ..addAll(_createNpcs(assets));

    final groundLayer = GroundLayer.bake(
      map,
      GroundResolver(map),
      assets.groundSheet,
    );
    
    return GameWorld(
      map: map,
      objects: objects,
      groundLayer: groundLayer,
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

    // -- Resources --
    FlowerPinkResource(gridPosition: const GridPosition(10, 8)),

    FarmPlot(gridPosition: const GridPosition(10, 3)),
    FarmPlot(gridPosition: const GridPosition(10, 2)),
    FarmPlot(gridPosition: const GridPosition(11, 2)),

    FarmPlot(gridPosition: const GridPosition(12, 4)),
    FarmPlot(gridPosition: const GridPosition(12, 5)),

    // -- Buildings --
    House(gridPosition: const GridPosition(30, 2)),
  ];



  /// === NPCS ===
  static List<GameObject> _createNpcs(
    GameAssets assets,
  ) {
    return [
      Npc(
        id: 'bob_dino',
        name: 'Bob Dino',
        gridPosition: const GridPosition(3, 10),
        character: assets.bobDino,

        dialogue: Dialogue(
          id: 'bob_intro',
          startLineId: 'start',
          lines: [
            DialogueLine(
              id: 'start',
              text: 'Salut ! Moi c’est Bob Dino. Bienvenue dans le coin !',
              nextLineId: 'welcome',
            ),
            DialogueLine(
              id: 'welcome',
              text: 'Tu viens de t’installer ici ?',
              nextLineId: 'question',
            ),
            DialogueLine(
              id: 'question',
              text: 'En tout cas, si tu as besoin d’un coup de main, n’hésite pas à venir me voir !',
            ),
          ],
        ),
      ),

      Npc(
        id: 'boreas',
        name: 'Boreley',
        gridPosition: const GridPosition(8, 14),
        character: assets.boreas,

        dialogue: Dialogue(
          id: 'boreley_intro',
          startLineId: 'start',
          lines: [
            DialogueLine(
              id: 'start',
              text: 'Salut ! Moi c’est Boreley. Bienvenue dans le coin !',
              nextLineId: 'question',
            ),

            DialogueLine(
              id: 'question',
              text: 'Tu viens de t’installer ici ?',
              choices: [
                DialogueChoice(
                  text: 'Oui, je viens d’arriver.',
                  nextLineId: 'newcomer',
                ),
                DialogueChoice(
                  text: 'Non, je connais déjà le coin.',
                  nextLineId: 'local',
                ),
                DialogueChoice(
                  text: 'Peut être.',
                  nextLineId: 'local',
                ),
                DialogueChoice(
                  text: 'Ca te regarde ?',
                  nextLineId: 'local',
                ),
                DialogueChoice(
                  text: 'Vous êtes qui ?',
                  nextLineId: 'local',
                ),
                DialogueChoice(
                  text: 'Ne me parlez plus.',
                  nextLineId: 'sorry',
                ),
              ],
            ),

            DialogueLine(
              id: 'newcomer',
              text: 'Alors bienvenue ! Tu verras, c’est un endroit agréable. Il y a un tas de truc a faire, tu ne va pas t’ennuyer. Passe me voir quand tu auras récolté beaucoup d’argent. J’ai pleins de truc cool à vendre. Mais c’est très cher. Tu devrais commencer à travailler dès maintenant l’ami. Aller, au boulot ! Ne me regarde pas comme ça. Je suis un capitaliste comme tout le monde. Va travailler et je partagerais peut être mes richesses avec toi. Allez hop au boulot. Alors bienvenue ! Tu verras, c’est un endroit agréable. Il y a un tas de truc a faire, tu ne va pas t’ennuyer. Passe me voir quand tu auras récolté beaucoup d’argent. J’ai pleins de truc cool à vendre. Mais c’est très cher. Tu devrais commencer à travailler dès maintenant l’ami. Aller, au boulot ! Ne me regarde pas comme ça. Je suis un capitaliste comme tout le monde. Va travailler et je partagerais peut être mes richesses avec toi. Allez hop au boulot. Alors bienvenue ! Tu verras, c’est un endroit agréable. Il y a un tas de truc a faire, tu ne va pas t’ennuyer. Passe me voir quand tu auras récolté beaucoup d’argent. J’ai pleins de truc cool à vendre. Mais c’est très cher. Tu devrais commencer à travailler dès maintenant l’ami. Aller, au boulot ! Ne me regarde pas comme ça. Je suis un capitaliste comme tout le monde. Va travailler et je partagerais peut être mes richesses avec toi. Allez hop au boulot. Alors bienvenue ! Tu verras, c’est un endroit agréable. Il y a un tas de truc a faire, tu ne va pas t’ennuyer. Passe me voir quand tu auras récolté beaucoup d’argent. J’ai pleins de truc cool à vendre. Mais c’est très cher. Tu devrais commencer à travailler dès maintenant l’ami. Aller, au boulot ! Ne me regarde pas comme ça. Je suis un capitaliste comme tout le monde. Va travailler et je partagerais peut être mes richesses avec toi. Allez hop au boulot.',
            ),

            DialogueLine(
              id: 'local',
              text: 'Ah, dans ce cas, tu connais sûrement les environs !',
            ),

            DialogueLine(
              id: 'sorry',
              text: 'Au revoir.',
            ),
          ],
        ),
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