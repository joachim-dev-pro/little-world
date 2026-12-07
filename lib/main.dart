import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/scheduler.dart';
import 'package:little_world/game/characters/players/player_gril.dart';

import 'package:little_world/game/rendering/game_assets.dart';
import 'package:little_world/game/rendering/sprite_sheet.dart';
import 'package:little_world/game/rendering/game_painter.dart';

import 'package:little_world/game/world/game_world.dart';
import 'package:little_world/game/world/grid_position.dart';
import 'package:little_world/game/world/world_generation.dart';
import 'package:little_world/game/world/game_player.dart';
import 'package:little_world/game/world/movement_direction.dart';

import 'package:little_world/game/characters/character_animation_type.dart';
import 'package:little_world/game/characters/character_loader.dart';
import 'package:little_world/game/characters/loaded_character.dart';
import 'package:little_world/game/characters/character_direction_resolver.dart';

import 'package:little_world/game/characters/pietro/pietro.dart';
import 'package:little_world/game/characters/bob_dino/bob_dino.dart';
import 'package:little_world/game/characters/players/player_boy.dart';
import 'package:little_world/game/characters/players/reptus.dart';
import 'package:little_world/game/characters/triceratops/triceratops.dart';

import 'package:little_world/game/objects/game_object.dart';
import 'package:little_world/game/objects/categories/character/character_object.dart';

import 'package:little_world/game/collision/collision_system.dart';
import 'package:little_world/game/camera/game_camera.dart';



void main() {
  runApp(const LittleWorldApp());
}


class LittleWorldApp extends StatelessWidget {
  const LittleWorldApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Little World',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const GameScreen(),
    );
  }
}


class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}


class _GameScreenState extends State<GameScreen>
    with SingleTickerProviderStateMixin {

  // Ground ==================
  late final Future<SpriteSheet> _grassSheetFuture;
  late final Future<SpriteSheet> _dirtSheetFuture;
  late final Future<SpriteSheet> _waterSheetFuture;

  // Environment =============
  late final Future<SpriteSheet> _vegetationFuture;
  late final Future<SpriteSheet> _houseFuture;

  // Characters ==============
  late final Future<LoadedCharacter> _playerBoyFuture;
  late final Future<LoadedCharacter> _playerGirlFuture;
  late final Future<LoadedCharacter> _reptusFuture;

  late final Future<LoadedCharacter> _pietroFuture;
  late final Future<LoadedCharacter> _triceratopsFuture;
  late final Future<LoadedCharacter> _bobDinoFuture;

  // Game ====================
  late final FocusNode _focusNode;
  late final Ticker _gameLoop;

  final Set<LogicalKeyboardKey> _pressedKeys = {};

  Duration _lastTick = Duration.zero;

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

    _pietroFuture = CharacterLoader.load(Pietro.definition);
    _triceratopsFuture = CharacterLoader.load(Triceratops.definition);
    _bobDinoFuture = CharacterLoader.load(BobDino.definition);

    // - Ground
    _grassSheetFuture = SpriteSheet
        .load('assets/images/pixel_crawler/environment/tilesets/Grass_Tiles.png');

    _dirtSheetFuture = SpriteSheet
        .load('assets/images/pixel_crawler/environment/tilesets/Floors_Tiles.png');

    _waterSheetFuture = SpriteSheet
        .load('assets/images/pixel_crawler/environment/tilesets/Water_Tiles.png');

    // - Environment
    _vegetationFuture = SpriteSheet
        .load('assets/images/pixel_crawler/environment/props/Vegetation.png');

    _houseFuture = SpriteSheet
        .load('assets/images/buildings/House.png');
    //
    

    /// === GAME LOOP ===
    _gameLoop = createTicker(_updateGame);


    /// === COMPLETE LOADING ===
    
    _loadFuture = Future.wait<Object>([
      _grassSheetFuture,
      _dirtSheetFuture,
      _waterSheetFuture,

      _vegetationFuture,
      _houseFuture,

      _playerBoyFuture,
      _playerGirlFuture,
      _reptusFuture,

      _pietroFuture,
      _triceratopsFuture,
      _bobDinoFuture,
    ]).then<GameAssets>((loaded) {

      final assets = GameAssets(
        grassSheet: loaded[0] as SpriteSheet,
        dirtSheet: loaded[1] as SpriteSheet,
        waterSheet: loaded[2] as SpriteSheet,

        vegetationSheet: loaded[3] as SpriteSheet,
        houseSheet: loaded[4] as SpriteSheet,

        playerBoy: loaded[5] as LoadedCharacter,
        playerGirl: loaded[6] as LoadedCharacter,
        reptus: loaded[7] as LoadedCharacter,

        pietro: loaded[8] as LoadedCharacter,
        triceratops: loaded[9] as LoadedCharacter,
        bobDino: loaded[10] as LoadedCharacter,
      );

      _player = GamePlayer(
        gridPosition: const GridPosition(6, 6),
        character: assets.playerBoy,
      );

      _world = WorldGeneration.createWorld(assets);
      /*
        triceratops: assets.triceratops,
        bobDino: assets.bobDino,
      );*/

      if (mounted) {
        _gameLoop.start();
      }

      return assets;
    });
  }
    
  



  // ==============================
  // KEYBOARD
  // ==============================

  KeyEventResult _handleKeyEvent(
    FocusNode node,
    KeyEvent event,
  ) {
    final key = event.logicalKey;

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
  // MOVEMENT INPUT
  // ==============================

  MovementDirection? _getMovementDirection() {
    double dx = 0;
    double dy = 0;

    final left =
        _pressedKeys.contains(LogicalKeyboardKey.arrowLeft) ||
        _pressedKeys.contains(LogicalKeyboardKey.keyA) ||
        _pressedKeys.contains(LogicalKeyboardKey.keyQ);

    final right =
        _pressedKeys.contains(LogicalKeyboardKey.arrowRight) ||
        _pressedKeys.contains(LogicalKeyboardKey.keyD);

    final up =
        _pressedKeys.contains(LogicalKeyboardKey.arrowUp) ||
        _pressedKeys.contains(LogicalKeyboardKey.keyW) ||
        _pressedKeys.contains(LogicalKeyboardKey.keyZ);

    final down =
        _pressedKeys.contains(LogicalKeyboardKey.arrowDown) ||
        _pressedKeys.contains(LogicalKeyboardKey.keyS);

    if (left != right) {
      dx = left ? -1 : 1;
    }

    if (up != down) {
      dy = up ? -1 : 1;
    }

    if (dx == 0 && dy == 0) return null;

    if (dx == -1 && dy == 0) return MovementDirection.left;
    if (dx == 1 && dy == 0) return MovementDirection.right;
    if (dx == 0 && dy == -1) return MovementDirection.up;
    if (dx == 0 && dy == 1) return MovementDirection.down;

    if (dx == -1 && dy == -1) return MovementDirection.upLeft;
    if (dx == 1 && dy == -1) return MovementDirection.upRight;
    if (dx == -1 && dy == 1) return MovementDirection.downLeft;
    if (dx == 1 && dy == 1) return MovementDirection.downRight;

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
        GameObjectCategory.character)) {
      if (object is CharacterObject) {
        changed = object.update(dt) || changed;
      }
    }

    // 3. Gestion des déplacements
    var directionChanged = false;

    if (!_player.isMoving) {
      final direction = _getMovementDirection();

      if (direction != null) {
        final newDirection =
            CharacterDirectionResolver.fromVector(
          Offset(
            direction.dx.toDouble(),
            direction.dy.toDouble(),
          ),
        );

        if (newDirection != _player.direction) {
          _player.direction = newDirection;
          directionChanged = true;
        }

        final destination = direction.getNextPosition(
          _player.gridPosition,
        );

        if (CollisionSystem.canMoveTo(
            _player, destination, _world)) {

          _player.startMovement(
            destination,
            diagonal: direction.isDiagonal,
          );
        }
      }
    }

    // 4. Selection automatique de l'animation
    final newAnimation = _player.isMoving
        ? CharacterAnimationType.run
        : CharacterAnimationType.idle;

    if (_player.currentAnimation != newAnimation) {
      _player.setAnimation(newAnimation);
      changed = true;
    }

    // 5. Caméra
    _camera.follow(_player.center, _world.map);

    // 6. Rafraichissement du rendu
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

              return CustomPaint(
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
                ),

                size: Size.infinite,
              );
            },
          ),
        ),
      ),

    );
  }
}