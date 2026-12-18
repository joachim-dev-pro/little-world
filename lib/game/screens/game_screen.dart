import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:little_world/assets/sprites/characters/boreas.dart';
import 'package:little_world/game/systems/dialogue/dialogue_manager.dart';
import 'package:little_world/game/world/objects/characters/npc/npc.dart';
import 'package:little_world/items/game_items.dart';
import 'package:little_world/game/objects/components/interactive.dart';
import 'package:little_world/game/objects/resources/cultivable/cultivable_resource.dart';

import 'package:little_world/entities/characters/character_animation_type.dart';
import 'package:little_world/entities/characters/character_loader.dart';
import 'package:little_world/entities/characters/loaded_character.dart';

import 'package:little_world/assets/sprites/characters/player_boy.dart';
import 'package:little_world/assets/sprites/characters/player_gril.dart';
import 'package:little_world/assets/sprites/characters/reptus.dart';
import 'package:little_world/assets/sprites/characters/pietro.dart';
import 'package:little_world/assets/sprites/characters/bob_dino.dart';
import 'package:little_world/game/systems/interaction_system.dart';

import 'package:little_world/game/systems/collision_system.dart';
import 'package:little_world/game/camera/game_camera.dart';

import 'package:little_world/game/world/objects/characters/character_object.dart';
import 'package:little_world/game/world/objects/game_object.dart';

import 'package:little_world/assets/game_assets.dart';
import 'package:little_world/game/rendering/game_painter.dart';
import 'package:little_world/assets/sprites/sprite_sheet.dart';

import 'package:little_world/game/player/game_player.dart';
import 'package:little_world/game/world/game_world.dart';
import 'package:little_world/core/geometry/grid_position.dart';
import 'package:little_world/core/geometry/movement_direction.dart';
import 'package:little_world/game/world/world_generation.dart';
import 'package:little_world/ui/dialogue/dialogue_widget.dart';



class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}



class _GameScreenState extends State<GameScreen>
    with SingleTickerProviderStateMixin {

  // Ground ==================
  late final Future<SpriteSheet> _groundSheetFuture;

  // Environment =============
  late final Future<SpriteSheet> _vegetationFuture;
  late final Future<SpriteSheet> _houseFuture;
  //late final Future<SpriteSheet> _plantFuture;
  late final Future<SpriteSheet> _vegetalResourcesFuture;

  // Characters ==============
  late final Future<LoadedCharacter> _playerBoyFuture;
  late final Future<LoadedCharacter> _playerGirlFuture;
  late final Future<LoadedCharacter> _reptusFuture;
  late final Future<LoadedCharacter> _boreasFuture;

  late final Future<LoadedCharacter> _pietroFuture;
  late final Future<LoadedCharacter> _bobDinoFuture;

  // Game ====================
  late final FocusNode _focusNode;
  late final Ticker _gameLoop;

  final Set<LogicalKeyboardKey> _pressedKeys = {};

  Duration _lastTick = Duration.zero;

  final InteractionSystem _interactionSystem = InteractionSystem();
  final DialogueManager _dialogueManager = DialogueManager();

  Npc? _currentNpc;

  Interactive? _interactionTarget;
  Interactive? _pendingInteractionTarget;

  bool _interactRequested = false;
  bool _dialogueAdvanceRequested = false;
  bool _gameReady = false;

  late final GamePlayer _player;
  late final GameWorld _world;
  late final GameCamera _camera;

  late final Future<GameAssets> _loadFuture;


  // ===========================
  // INIT
  // ===========================

  @override
  void initState() {
    super.initState();

    _focusNode = FocusNode();

    _camera = GameCamera(
      viewportSize: const Size(
        GamePainter.virtualWidth,
        GamePainter.virtualHeight,
      ),
    );


    /// === LOADING ===
    
    // - Characters
    _playerBoyFuture = CharacterLoader.load(PlayerBoy.definition);
    _playerGirlFuture = CharacterLoader.load(PlayerGirl.definition);
    _reptusFuture = CharacterLoader.load(Reptus.definition);
    _boreasFuture = CharacterLoader.load(Boreas.definition);

    _pietroFuture = CharacterLoader.load(Pietro.definition);
    _bobDinoFuture = CharacterLoader.load(BobDino.definition);

    // - Ground
    _groundSheetFuture = SpriteSheet.load('assets/images/tiles/Ground_Spritesheet.png');

    // - Environment
    _vegetationFuture = SpriteSheet
        .load('assets/images/environment/Vegetation.png');

    _houseFuture = SpriteSheet
        .load('assets/images/buildings/House.png');

    /*_plantFuture = SpriteSheet
        .load('assets/images/environment/Plants.png');*/
    
    _vegetalResourcesFuture = SpriteSheet
        .load('assets/images/environment/Vegetal_Resources.png');
    //
    

    /// === GAME LOOP ===
    _gameLoop = createTicker(_updateGame);


    /// === COMPLETE LOADING ===
    
    _loadFuture = Future.wait<Object>([
      _groundSheetFuture,

      _vegetationFuture,
      _houseFuture,
      //_plantFuture,
      _vegetalResourcesFuture,

      _playerBoyFuture,
      _playerGirlFuture,
      _reptusFuture,
      _boreasFuture,

      _pietroFuture,
      _bobDinoFuture,
    ]).then<GameAssets>((loaded) {

      final assets = GameAssets(
        groundSheet: loaded[0] as SpriteSheet,

        vegetationSheet: loaded[1] as SpriteSheet,
        houseSheet: loaded[2] as SpriteSheet,
        //plantSheet: loaded[3] as SpriteSheet,
        vegetalResourcesSheet: loaded[3] as SpriteSheet,

        playerBoy: loaded[4] as LoadedCharacter,
        playerGirl: loaded[5] as LoadedCharacter,
        reptus: loaded[6] as LoadedCharacter,
        boreas: loaded[7] as LoadedCharacter,

        pietro: loaded[8] as LoadedCharacter,
        bobDino: loaded[9] as LoadedCharacter,
      );

      _player = GamePlayer(
        gridPosition: const GridPosition(6, 6),
        character: assets.boreas,
      );


      // =======================================================================
      // === === DEBUG === === === DEBUG === === === DEBUG === === === DEBUG ===
      // DEBUG === === === DEBUG === === === DEBUG === === === DEBUG === === ===
      // === === === DEBUG === === === DEBUG === === === DEBUG === === === DEBUG
      // === DEBUG === === === DEBUG === === === DEBUG === === === DEBUG === ===

      _player.inventory.add(GameItems.berryPurple, 3);
      _player.inventory.add(GameItems.seedBerryPurple, 25);
      _player.inventory.add(GameItems.seedGrape, 25);
      _player.inventory.add(GameItems.seedLemon, 25);

      print([
        'Baies violettes : ${_player.inventory.quantityOf(GameItems.berryPurple)}',
        'Graines de baie violette : ${_player.inventory.quantityOf(GameItems.seedBerryPurple)}',
        'Graines de raisin : ${_player.inventory.quantityOf(GameItems.seedGrape)}',
        'Graines de citron : ${_player.inventory.quantityOf(GameItems.seedLemon)}',
      ]);

      // === === DEBUG === === === DEBUG === === === DEBUG === === === DEBUG ===
      // DEBUG === === === DEBUG === === === DEBUG === === === DEBUG === === ===
      // === === === DEBUG === === === DEBUG === === === DEBUG === === === DEBUG
      // === DEBUG === === === DEBUG === === === DEBUG === === === DEBUG === ===
      // =======================================================================



      _world = WorldGeneration.createWorld(assets);

      _gameReady = true;

      if (mounted) {
        _gameLoop.start();
      }

      return assets;
    });
  }
    
  

  // ==============================
  // NEXT DIALOGUE
  // ==============================

  void _advanceDialogue() {
    if (!_dialogueManager.isActive) return;

    _dialogueManager.next();

    if (!_dialogueManager.isActive) {
      _currentNpc = null;
      _pressedKeys.clear();
      _player.setAnimation(CharacterAnimationType.idle);
    }
  }



  // ==============================
  // KEYBOARD
  // ==============================

  KeyEventResult _handleKeyEvent(
    FocusNode node,
    KeyEvent event,
  ) {

    // Interaction
    final key = event.logicalKey;

    if (key == LogicalKeyboardKey.keyE) {
      if (event is KeyDownEvent && _gameReady) {
        if (_dialogueManager.isActive) {
          _dialogueAdvanceRequested = true;
        } else {
          _interactRequested = true;
        }
      }

      if (_dialogueManager.isActive) {
        return KeyEventResult.handled;
      }
    }

    // Inventory selection
    final hotbarIndex = _getHotbarIndex(key);

    if (hotbarIndex != null) {
      if (event is KeyDownEvent && _gameReady) {
        _player.selectSlot(hotbarIndex);
      }

      return KeyEventResult.handled;
    }

    // Movement
    final movementKeys = {
      LogicalKeyboardKey.arrowUp,
      LogicalKeyboardKey.arrowDown,
      LogicalKeyboardKey.arrowLeft,
      LogicalKeyboardKey.arrowRight,
      LogicalKeyboardKey.keyW,
      LogicalKeyboardKey.keyA,
      LogicalKeyboardKey.keyS,
      LogicalKeyboardKey.keyD,
      LogicalKeyboardKey.keyZ,
      LogicalKeyboardKey.keyQ,
    };

    if (!movementKeys.contains(key)) {
      return KeyEventResult.ignored;
    }

    if (event is KeyDownEvent) {
      _pressedKeys.add(key);
      return KeyEventResult.handled;
    }

    if (event is KeyUpEvent) {
      _pressedKeys.remove(key);
      return KeyEventResult.handled;
    }

    return KeyEventResult.ignored;
  }



  // ==============================
  // INVENTORY INPUT
  // ==============================

  int? _getHotbarIndex(LogicalKeyboardKey key) {
    const keys = [
      LogicalKeyboardKey.digit1,
      LogicalKeyboardKey.digit2,
      LogicalKeyboardKey.digit3,
      LogicalKeyboardKey.digit4,
      LogicalKeyboardKey.digit5,
      LogicalKeyboardKey.digit6,
      LogicalKeyboardKey.digit7,
      LogicalKeyboardKey.digit8,
      LogicalKeyboardKey.digit9,
      LogicalKeyboardKey.digit0,
    ];

    final index = keys.indexOf(key);

    return index == -1
        ? null
        : index;
  }



  // ==============================
  // MOVEMENT INPUT
  // ==============================

  MovementDirection? _getMovementDirection() {
    //double dx = 0;
    //double dy = 0;

    final up =
        _pressedKeys.contains(LogicalKeyboardKey.arrowUp) ||
        _pressedKeys.contains(LogicalKeyboardKey.keyW) ||
        _pressedKeys.contains(LogicalKeyboardKey.keyZ);

    final down =
        _pressedKeys.contains(LogicalKeyboardKey.arrowDown) ||
        _pressedKeys.contains(LogicalKeyboardKey.keyS);

    final left =
        _pressedKeys.contains(LogicalKeyboardKey.arrowLeft) ||
        _pressedKeys.contains(LogicalKeyboardKey.keyA) ||
        _pressedKeys.contains(LogicalKeyboardKey.keyQ);

    final right =
        _pressedKeys.contains(LogicalKeyboardKey.arrowRight) ||
        _pressedKeys.contains(LogicalKeyboardKey.keyD);

    if (up) return MovementDirection.up;
    if (down) return MovementDirection.down;
    if (left) return MovementDirection.left;
    if (right) return MovementDirection.right;

    return null;
  }



  // ==============================
  // GAME LOOP
  // ==============================

  void _updateGame(Duration elapsed) {
    final delta =
        (elapsed - _lastTick).inMicroseconds /
        Duration.microsecondsPerSecond;

    _lastTick = elapsed;
    final dt = math.min(delta, 0.05);
    var changed = false;

    // 1. Mise a jour du joueur
    changed = _player.update(dt);

    // 2. Mise a jour des autres personnages
    for (final object in _world.objects.byCategory(
        GameObjectCategory.character,
    )) {
      if (object is CharacterObject) {
        changed = object.update(dt) || changed;
      }
    }

    // 3. Mise a jour des ressources cultivables
    for (final object in _world.objects.objects) {
      if (object is CultivableResource) {
        changed = object.update(dt) || changed;
      }
    }

    // 4. Dialogue
    if (_dialogueAdvanceRequested) {
      _dialogueAdvanceRequested = false;

      if (_dialogueManager.isActive) {
        _advanceDialogue();
        changed = true;
      }
    }

    // 5. Interaction en attente
    if (_pendingInteractionTarget != null &&
        _player.isOneShotAnimationFinished) {
      
      final target = _pendingInteractionTarget!;

      if (target is Npc && target.dialogue != null) {
        final started = _dialogueManager.start(target.dialogue!);

        if (started) {
          _currentNpc = target;
          _player.setAnimation(CharacterAnimationType.idle);
        }
      } else {
        _interactionSystem.interact(
          target: target,
          interactor: _player,
        );
      }

      _pendingInteractionTarget = null;
      changed = true;
    }

    // 6. Gestion des déplacements
    var directionChanged = false;

    if (!_dialogueManager.isActive &&
        !_player.isMoving &&
        _pendingInteractionTarget == null) {
      final direction = _getMovementDirection();

      if (direction != null) {
        if (direction != _player.direction) {
          _player.direction = direction;
          directionChanged = true;
        }

        final destination = direction.getNextPosition(
          _player.gridPosition,
        );

        if (CollisionSystem.canMoveTo(
            _player, destination, _world,
          )) {
          _player.startMovement(destination);
        }
      }
    }

    // 7. Recherche de la cible d'interactions
    final newTarget = _interactionSystem.findTarget(
      world: _world,
      interactor: _player,
    );

    if (!identical(newTarget, _interactionTarget)) {
      _interactionTarget = newTarget;
      changed = true;
    }

    // 8. Déclenchement d'une interaction
    if (_interactRequested) {
      _interactRequested = false;

      if (!_dialogueManager.isActive &&
          !_player.isMoving &&
          _pendingInteractionTarget == null &&
          _interactionTarget != null) {
        final started = _player.playAnimationOnce(
          CharacterAnimationType.interact,
        );

        if (started) {
          _pendingInteractionTarget = _interactionTarget;
          changed = true;
        }

        /*
        _interactionSystem.interact(
          target: _interactionTarget,
          interactor: _player,
        );

        changed = true;
        */
      }
    }

    // 9. Selection automatique de l'animation
    if (!_dialogueManager.isActive &&
        _pendingInteractionTarget == null) {
      final newAnimation = _player.isMoving
          ? CharacterAnimationType.run
          : CharacterAnimationType.idle;

      if (_player.currentAnimation != newAnimation) {
        _player.setAnimation(newAnimation);
        changed = true;
      }
    }

    // 9. Caméra
    _camera.follow(_player.center, _world.map);

    // 10. Rafraichissement du rendu
    if (changed || directionChanged) {
      setState(() {});
    }
  }



  // ==============================
  // DISPOSE
  // ==============================

  @override
  void dispose() {
    _gameLoop.stop();
    _gameLoop.dispose();
    _focusNode.dispose();
    
    super.dispose();
  }



  // ==============================
  // BUILD
  // ==============================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF172C27),

      body: Focus(
        autofocus: true,
        focusNode: _focusNode,
        onKeyEvent: _handleKeyEvent,

        child: SizedBox.expand(
          child: FutureBuilder<GameAssets>(
            future: _loadFuture,

            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return Center(
                  child: Text(
                    'Erreur de chargement : ${snapshot.error}',
                  ),
                );
              }

              if (!snapshot.hasData) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }

              final assets = snapshot.data!;

              return Stack(
                children: [
                  Positioned.fill(
                    child: CustomPaint(
                      painter: GamePainter(
                        //.........DEBUG COLLISION......................DEBUG COLLISION...........//
                        //...........................DEBUG COLLISION..............................//
                        showCollisionDebug: false, //..........................DEBUG COLLISION....//
                        //....................................DEBUG COLLISION.....................//
                        //OLLISION...........DEBUG COLLISION...........................DEBUG COLLI//

                        assets: assets,
                        world: _world,
                        camera: _camera,
                        player: _player,
                        interactionTarget: _interactionTarget,
                      ),

                      //size: Size.infinite,
                    ),
                  ),

                  if (_dialogueManager.isActive &&
                      _currentNpc != null &&
                      _dialogueManager.currentLine != null)
                    DialogueWidget(
                      speakerName: _currentNpc!.name,
                      text: _dialogueManager.currentLine!.text,
                      choices: _dialogueManager.currentLine!.choices,
                      onContinue: _advanceDialogue,
                      onSelectChoice: (choice) {
                        _dialogueManager.selectChoice(choice);
                        setState(() {});
                      },
                    ),
                ],
              );
              
            },
          ),
        ),
      ),

    );
  }
}