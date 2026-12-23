import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:little_world/assets/sprites/characters/boreas.dart';
import 'package:little_world/assets/sprites/characters/jimmy.dart';
import 'package:little_world/game/core/game_loop_controller.dart';
import 'package:little_world/game/input/game_input_controller.dart';
import 'package:little_world/game/systems/audio/audio_manager.dart';
import 'package:little_world/game/systems/dialogue/dialogue_manager.dart';
import 'package:little_world/game/systems/input/game_input_context.dart';
import 'package:little_world/game/systems/input/game_input_handler.dart';
import 'package:little_world/items/game_items.dart';

import 'package:little_world/entities/characters/character_loader.dart';
import 'package:little_world/entities/characters/loaded_character.dart';

import 'package:little_world/assets/sprites/characters/player_boy.dart';
import 'package:little_world/assets/sprites/characters/player_gril.dart';
import 'package:little_world/assets/sprites/characters/reptus.dart';
import 'package:little_world/assets/sprites/characters/pietro.dart';
import 'package:little_world/assets/sprites/characters/bob_dino.dart';
import 'package:little_world/game/systems/interaction_system.dart';

import 'package:little_world/game/camera/game_camera.dart';

import 'package:little_world/assets/game_assets.dart';
import 'package:little_world/game/rendering/game_painter.dart';
import 'package:little_world/assets/sprites/sprite_sheet.dart';

import 'package:little_world/game/player/game_player.dart';
import 'package:little_world/game/world/game_world.dart';
import 'package:little_world/core/geometry/grid_position.dart';
import 'package:little_world/game/world/world_generation.dart';
import 'package:little_world/ui/console/game_console.dart';
import 'package:little_world/ui/console/game_controls.dart';
import 'package:little_world/ui/console/game_display.dart';
import 'package:little_world/ui/dialogue/dialogue_widget.dart';
import 'package:little_world/ui/inventory/inventory_widget.dart';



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
  late final Future<LoadedCharacter> _jimmyFuture;

  late final Future<LoadedCharacter> _pietroFuture;
  late final Future<LoadedCharacter> _bobDinoFuture;

  // Audio ==================
  late final AudioManager _audioManager;
  bool _musicStarted = false;

  // Game ====================
  late final FocusNode _focusNode;
  late final GameAssets _assets;

  final InteractionSystem _interactionSystem = InteractionSystem();
  final DialogueManager _dialogueManager = DialogueManager();

  final GameInputController _input = GameInputController();

  late final GameLoopController _gameLoopController;

  bool _loopInitialized = false;
  bool _gameReady = false;

  late final GamePlayer _player;
  late final GameWorld _world;
  late final GameCamera _camera;

  late final Future<GameAssets> _loadFuture;

  late final GameInputHandler _inputHandler;

  final GlobalKey<DialogueWidgetState> _dialgueKey =
      GlobalKey<DialogueWidgetState>();

  final GlobalKey<InventoryWidgetState> _inventoryKey =
      GlobalKey<InventoryWidgetState>();

  GameInputContext _uiInputContext = GameInputContext.game;



  // ===========================
  // INIT
  // ===========================

  @override
  void initState() {
    super.initState();

    _focusNode = FocusNode();

    _audioManager = AudioManager();

    _camera = GameCamera(
      viewportSize: const Size(
        GamePainter.virtualWidth,
        GamePainter.virtualHeight,
      ),
      zoom: 1.375,
    );


    /// === LOADING ===
    
    // - Characters
    _playerBoyFuture = CharacterLoader.load(PlayerBoy.definition);
    _playerGirlFuture = CharacterLoader.load(PlayerGirl.definition);
    _reptusFuture = CharacterLoader.load(Reptus.definition);
    _boreasFuture = CharacterLoader.load(Boreas.definition);
    _jimmyFuture = CharacterLoader.load(Jimmy.definition);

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
      _jimmyFuture,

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
        jimmy: loaded[8] as LoadedCharacter,

        pietro: loaded[9] as LoadedCharacter,
        bobDino: loaded[10] as LoadedCharacter,
      );

      _assets = assets;

      _player = GamePlayer(
        gridPosition: const GridPosition(4, 6),
        character: assets.jimmy,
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

      if (!mounted) return assets;

      _gameLoopController = GameLoopController(
        vsync: this,
        world: _world,
        player: _player,
        camera: _camera,
        input: _input,
        interactionSystem: _interactionSystem,
        dialogueManager: _dialogueManager,
        onChanged: () {
          if (mounted) {
            setState(() {});
          }
        },
      );

      _inputHandler = GameInputHandler(
        input: _input,
        handlers: {
          GameInputContext.game: (input) {
            switch (input) {
              case GameInput.actionA:
                _gameLoopController.requestActionA();
                break;

              case GameInput.actionB:
                setState(() {
                  _uiInputContext = _uiInputContext == GameInputContext.inventory
                    ? GameInputContext.game
                    : GameInputContext.inventory;
                });
                break;

              default: break;
            }
          },

          GameInputContext.inventory: (input) {
            switch (input) {
              case GameInput.up:
                _inventoryKey.currentState?.moveSelection(-5);
                break;

              case GameInput.down:
                _inventoryKey.currentState?.moveSelection(5);
                break;

              case GameInput.left:
                _inventoryKey.currentState?.moveSelection(-1);
                break;

              case GameInput.right:
                _inventoryKey.currentState?.moveSelection(1);
                break;

              case GameInput.actionB:
                setState(() {
                  _uiInputContext = GameInputContext.game;
                });
                break;
              
              default: break;
            }
          },

          GameInputContext.dialogue: (input) {
            switch (input) {
              case GameInput.actionA:
                if (_dialgueKey.currentState?.isShowingChoices == true) {
                  _gameLoopController.confirmDialogueChoice();
                } else {
                  _dialgueKey.currentState?.continueDialogue();
                }
                break;

              case GameInput.up:
                _gameLoopController.moveDialogueSelection(-1);
                break;

              case GameInput.down:
                _gameLoopController.moveDialogueSelection(1);
                break;

              default: break;
            }
          },
        },
      );

      _loopInitialized = true;
      _gameReady = true;

      _gameLoopController.start();

      return assets;
    });
  }


  // ==============================
  // AUDIO
  // ==============================

  Future<void> _startMusic() async {
    if (_musicStarted) return;
    _musicStarted = true;

    try {
      await _audioManager.playMusic('audio/AdvStart_V1.mp3');
    } catch (e) {
      _musicStarted = false;
      debugPrint('Error starting music: $e');
    }
  }
    


  // ==============================
  // KEYBOARD
  // ==============================

  KeyEventResult _handleKeyEvent(
    FocusNode node,
    KeyEvent event,
  ) {
    final key = event.logicalKey;
    final input = _getGameInput(key);

    if (input != null) {
      if (event is KeyDownEvent) {
        if (!_gameReady) return KeyEventResult.handled;

        _startMusic();

        _inputHandler.press(_activeInputContext, input);
        return KeyEventResult.handled;
      }

      if (event is KeyUpEvent) {
        if (!_gameReady) {
          _inputHandler.release(input);
        }
        
        return KeyEventResult.handled;
      }

      return KeyEventResult.handled;
    }

    // 2. Bloquer les autres commandes pendant un dialogue
    if (_dialogueManager.isActive) {
      return KeyEventResult.handled;
    }

    // 3. Sélection de la hotbar
    final hotbarIndex = _getHotbarIndex(key);

    if (hotbarIndex != null) {
      if (event is KeyDownEvent && _gameReady) {
        _player.selectSlot(hotbarIndex);
        setState(() {});
      }

      return KeyEventResult.handled;
    }

    return KeyEventResult.ignored;
  }


  // ==============================
  // GAME INPUT
  // ==============================

  GameInputContext get _activeInputContext {
    if (_dialogueManager.isActive) {
      return GameInputContext.dialogue;
    }

    return _uiInputContext;
  }


  GameInput? _getGameInput(LogicalKeyboardKey key) {
    switch (key) {
      // - cross
      case LogicalKeyboardKey.arrowUp:
      case LogicalKeyboardKey.keyW:
      case LogicalKeyboardKey.keyZ:
        return GameInput.up;

      case LogicalKeyboardKey.arrowDown:
      case LogicalKeyboardKey.keyS:
        return GameInput.down;

      case LogicalKeyboardKey.arrowLeft:
      case LogicalKeyboardKey.keyA:
      case LogicalKeyboardKey.keyQ:
        return GameInput.left;

      case LogicalKeyboardKey.arrowRight:
      case LogicalKeyboardKey.keyD:
        return GameInput.right;

      // - Actions
      case LogicalKeyboardKey.keyE:
        return GameInput.actionA;

      case LogicalKeyboardKey.escape:
        return GameInput.actionB;

      /*case LogicalKeyboardKey.enter:
        return GameInput.start;

      case LogicalKeyboardKey.tab:
        return GameInput.select;*/

      default: return null;
    }
  }



  // ==============================
  // INVENTORY SELECTION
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
  // DISPOSE
  // ==============================

  @override
  void dispose() {
    if (_loopInitialized) {
      _gameLoopController.dispose();
      _world.dispose();
    }

    _audioManager.dispose();

    _focusNode.dispose();
    super.dispose();
  }



  // ==============================
  // BUILD
  // ==============================

  @override
  Widget build(BuildContext context) {
    return Focus(
        autofocus: true,
        focusNode: _focusNode,
        onKeyEvent: _handleKeyEvent,

        child: GameConsole(
          display: SizedBox.expand(
            child: FutureBuilder<GameAssets>(
              future: _loadFuture,

              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(child: Text(
                    'Erreur de chargement : ${snapshot.error}',
                  ),);
                }

                if (!snapshot.hasData) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                final assets = snapshot.data!;

                return GameDisplay(
                  assets: assets,
                  world: _world,
                  camera: _camera,
                  player: _player,
                  
                  interactionTarget: _gameLoopController.interactionTarget,
                );
              },
            ),
          ),

          controls: GameControls(
            onPressed: (input) {
              if (!_gameReady) return;
              _startMusic();
              _inputHandler.press(_activeInputContext, input);
            },
            onReleased: (input) {
              if (!_gameReady) return;
              _inputHandler.release(input);
            },
          ),

          /*
          secondaryScreen: _gameReady && _dialogueManager.isActive
              ? DialogueWidget(
                  key: _dialgueKey,
                  speakerName: _dialogueManager.currentNpc!.name,
                  text: _dialogueManager.currentLine!.text,
                  choices: _dialogueManager.currentLine!.choices,
                  selectedChoiceIndex: _dialogueManager.selectedChoiceIndex,

                  onContinue: _gameLoopController.advanceDialogue,
                  onSelectChoice: _gameLoopController.selectDialogueChoice,
                )
              : null,*/
          
          secondaryScreen: _gameReady &&
                           _uiInputContext == GameInputContext.inventory
              ? InventoryWidget(
                key: _inventoryKey,
                  inventory: _player.inventory,
                  assets: _assets,
                )
              : _gameReady && _dialogueManager.isActive
                  ? DialogueWidget(
                      key: _dialgueKey,
                      speakerName: _dialogueManager.currentNpc!.name,
                      text: _dialogueManager.currentLine!.text,
                      choices: _dialogueManager.currentLine!.choices,
                      selectedChoiceIndex: _dialogueManager.selectedChoiceIndex,

                      onContinue: _gameLoopController.advanceDialogue,
                      onSelectChoice: _gameLoopController.selectDialogueChoice,
                    )
                  : null,

          maxDisplayWidth: 500,
          maxDisplayHeight: 280,
          pixelPerfect: false,
        ),
      );
  }
}