import 'package:flutter/material.dart';

import 'package:little_world/assets/game_assets.dart';
import 'package:little_world/game/world/game_world.dart';
import 'package:little_world/game/camera/game_camera.dart';
import 'package:little_world/game/player/game_player.dart';

import 'package:little_world/game/objects/components/interactive.dart';

import 'package:little_world/game/systems/dialogue/dialogue_choice.dart';
import 'package:little_world/ui/dialogue/dialogue_widget.dart';

import 'package:little_world/game/rendering/game_painter.dart';


class GameDisplay extends StatelessWidget{
  final GameAssets assets;
  final GameWorld world;
  final GameCamera camera;
  final GamePlayer player;

  final Interactive? interactionTarget;

  final String? speakerName;
  final String? dialogueText;
  final List<DialogueChoice> dialogueChoises;

  final VoidCallback onDialogueContinue;
  final ValueChanged<DialogueChoice> onSelectChoice;


  const GameDisplay({
    super.key,
    required this.assets,
    required this.world,
    required this.camera,
    required this.player,
    required this.interactionTarget,
    required this.speakerName,
    required this.dialogueText,
    this.dialogueChoises = const [],
    required this.onDialogueContinue,
    required this.onSelectChoice,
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

        if (speakerName != null && dialogueText != null)
          DialogueWidget(
            speakerName: speakerName!,
            text: dialogueText!,
            choices: dialogueChoises,
            onContinue: onDialogueContinue,
            onSelectChoice: onSelectChoice,
          ),
      ],
    );
  }
}