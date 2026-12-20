import 'package:flutter/material.dart';

import 'package:little_world/assets/game_assets.dart';
import 'package:little_world/game/world/game_world.dart';
import 'package:little_world/game/camera/game_camera.dart';
import 'package:little_world/game/player/game_player.dart';

import 'package:little_world/game/objects/components/interactive.dart';

import 'package:little_world/game/rendering/game_painter.dart';


class GameDisplay extends StatelessWidget{
  final GameAssets assets;
  final GameWorld world;
  final GameCamera camera;
  final GamePlayer player;

  final Interactive? interactionTarget;


  const GameDisplay({
    super.key,
    required this.assets,
    required this.world,
    required this.camera,
    required this.player,
    required this.interactionTarget,
  });


  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [

        Positioned.fill(
          child: CustomPaint(
            painter: GamePainter(
            // ================================ //
            // ==== DEBUG ==== DEBUG ==== DEBUG //
            // DEBUG ==== DEBUG ==== DEBUG ==== //
            // ================================ //
              showCollisionDebug: false,
            // ================================ //
            // ==== DEBUG ==== DEBUG ==== DEBUG //
            // DEBUG ==== DEBUG ==== DEBUG ==== //
            // ================================ //

              assets: assets,
              world: world,
              camera: camera,
              player: player,
              interactionTarget: interactionTarget,
            ),
          ),
        ),
        
      ],
    );
  }
}