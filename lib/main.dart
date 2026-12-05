import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/scheduler.dart';
import 'package:little_world/game/characters/bob_dino/bob_dino.dart';
import 'package:little_world/game/characters/triceratops/triceratops.dart';
import 'package:little_world/game/objects/categories/character/npc.dart';
import 'package:little_world/game/objects/game_object.dart';
import 'dart:math' as math;

import 'package:little_world/game/rendering/game_assets.dart';
import 'package:little_world/game/rendering/sprite_sheet.dart';
import 'package:little_world/game/rendering/game_painter.dart';

import 'package:little_world/game/world/game_world.dart';
import 'package:little_world/game/world/grid_position.dart';
import 'package:little_world/game/world/movement_direction.dart';
import 'package:little_world/game/world/world_generation.dart';
import 'package:little_world/game/world/game_player.dart';

import 'package:little_world/game/characters/character_animation_type.dart';
import 'package:little_world/game/characters/character_direction.dart';
import 'package:little_world/game/characters/character_loader.dart';
import 'package:little_world/game/characters/loaded_character.dart';
import 'package:little_world/game/characters/character_direction_resolver.dart';
import 'package:little_world/game/characters/pietro/pietro.dart';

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

  late final Future<SpriteSheet> _grassSheetFuture;
  late final Future<SpriteSheet> _dirtSheetFuture;
  late final Future<SpriteSheet> _waterSheetFuture;

  late final Future<SpriteSheet> _vegetationFuture;

  late final Future<LoadedCharacter> _characterFuture;
  late final Future<LoadedCharacter> _triceratopsFuture;
  late final Future<LoadedCharacter> _bobDinoFuture;

  late final FocusNode _focusNode;
  late final Ticker _gameLoop;

  final Set<LogicalKeyboardKey> _pressedKeys = {};

  Duration _lastTick = Duration.zero;

  //static const double playerSpeed = 100;

  late final GamePlayer _player;
  late final GameWorld _world;
  late final GameCamera _camera;

  LoadedCharacter? _character;
  int _characterFrame = 0;

  CharacterDirection _characterDirection =
      CharacterDirection.down;

  CharacterAnimationType _characterAnimationType =
      CharacterAnimationType.idle;

  Duration _animationElapsed = Duration.zero;


  @override
  void initState() {
    super.initState();

    _player = GamePlayer(
      gridPosition: const GridPosition(6, 6),
    );

    _focusNode = FocusNode();

    _camera = GameCamera(
      viewportSize: const Size(
        GamePainter.virtualWidth,
        GamePainter.virtualHeight,
      ),
    );

    // Characters Loading
    _characterFuture = CharacterLoader.load(Pietro.definition);
    _triceratopsFuture = CharacterLoader.load(Triceratops.definition);
    _bobDinoFuture = CharacterLoader.load(BobDino.definition);


    // Spritesheets Loading
    _grassSheetFuture = SpriteSheet
        .load('assets/images/pixel_crawler/environment/tilesets/Grass_Tiles.png');

    _dirtSheetFuture = SpriteSheet
        .load('assets/images/pixel_crawler/environment/tilesets/Floors_Tiles.png');

    _waterSheetFuture = SpriteSheet
        .load('assets/images/pixel_crawler/environment/tilesets/Water_Tiles.png');

    _vegetationFuture = SpriteSheet
        .load('assets/images/pixel_crawler/environment/props/Vegetation.png');

    _gameLoop = createTicker(_updateGame);

    // Wait for complete Loading
    Future.wait([
      _characterFuture,
      _triceratopsFuture,
      _bobDinoFuture,
    ]).then((characters) {
      if (!mounted) return;

      _character = characters[0];

      _world = WorldGeneration.createWorld(
        triceratops: characters[1],
        bobDino: characters[2],
      );

      _gameLoop.start();

      setState(() {});
    });

    
    //_characterFuture.then((character) { _character = character; });

    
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

    // Évite les déplacements trop importants après une interruption.
    final dt = math.min(delta, 0.05);

    // 1. Met a jour l'interp du déplacement joueur
    //    Met a jour les anims des characters (hors player pour l'instant)
    _player.update(dt);

    for (final object in _world.objects.byCategory(
        GameObjectCategory.character)) {
      if (object is Npc) {
        object.update(dt);
      }
    }

    // 2. Si le joueur est immobile, tente de commencer
    //    un nouveau déplacement
    var directionChanged = false;

    if (!_player.isMoving) {
      final direction = _getMovementDirection();

      if (direction != null) {
        final newCharacterDirection =
            CharacterDirectionResolver.fromVector(
          Offset(
            direction.dx.toDouble(),
            direction.dy.toDouble(),
          ),
        );

        if (newCharacterDirection != _characterDirection) {
          _characterDirection = newCharacterDirection;
          directionChanged = true;
        }

        final destination = direction.getNextPosition(
          _player.gridPosition,
        );

        if (CollisionSystem.canMoveTo(_player, destination, _world)) {
          _player.startMovement(
            destination,
            diagonal: direction.isDiagonal,
          );
        }
      }
    }

    // 3. L'animation dépend du déplacement réel,
    //    et non simplement des touches maintenues
    final isMoving = _player.isMoving;

    final newAnimationType = isMoving
        ? CharacterAnimationType.run
        : CharacterAnimationType.idle;

    var animationChanged = false;

    if (newAnimationType != _characterAnimationType) {
      _characterAnimationType = newAnimationType;

      _animationElapsed = Duration.zero;
      _characterFrame = 0;

      animationChanged = true;
    }

    // 4. Mise à jour de l'animation
    final animation = _character?.getAnimation(
      _characterAnimationType,
    );

    if (animation != null) {
      _animationElapsed += Duration(
        microseconds: (dt * Duration.microsecondsPerSecond).round(),
      );

      final newFrame = (
        _animationElapsed.inMilliseconds ~/
        animation.data.frameDurationMs
      ) % animation.data.frameCount;

      if (newFrame != _characterFrame) {
        _characterFrame = newFrame;
        animationChanged = true;
      }
    }

    // 5. La caméra suit la position interpolée du joueur
    _camera.follow(_player.center, _world.map);

    // 6. Rafraichissement du rendu
    if (isMoving || animationChanged || directionChanged) {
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
          child: FutureBuilder<List<Object>>(
            future: Future.wait<Object>([
              _grassSheetFuture,
              _dirtSheetFuture,
              _waterSheetFuture,
              _vegetationFuture,
              _characterFuture,
            ]),
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return Center(
                  child: Text('Erreur de chargement : ${snapshot.error}'),
                );
              }

              if (!snapshot.hasData) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }

              return CustomPaint(
                painter: GamePainter(
                  showCollisionDebug: true,

                  grassSheet: snapshot.data![0] as SpriteSheet,
                  dirtSheet: snapshot.data![1] as SpriteSheet,
                  waterSheet: snapshot.data![2] as SpriteSheet,

                  assets: GameAssets(
                    vegetationSheet: snapshot.data![3] as SpriteSheet,
                  ),

                  character: snapshot.data![4] as LoadedCharacter,
                  
                  characterFrame: _characterFrame,
                  characterDirection: _characterDirection,
                  animationType: _characterAnimationType,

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