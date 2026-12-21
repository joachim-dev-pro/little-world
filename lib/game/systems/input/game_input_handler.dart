import 'dart:ui';
import 'package:flutter/foundation.dart';

import 'game_input_context.dart';
import 'package:little_world/game/input/game_input_controller.dart';


class GameInputHandler {
  final GameInputController input;

  final VoidCallback onGameActionA;
  final VoidCallback onDialogueActionA;
  final void Function(GameInput input) onDialogueDirection;

  final void Function(
    GameInputContext context,
    GameInput input,
  )? onContextInput;

  GameInputHandler({
    required this.input,
    required this.onGameActionA,
    required this.onDialogueActionA,
    required this.onDialogueDirection,
    this.onContextInput,
  });

  void press(GameInputContext context, GameInput value) {
    // Évite de traiter plusieurs fois une même pression.
    if (!input.press(value)) return;

    switch (context) {
      case GameInputContext.game:
        _handleGameInput(value);
        break;

      case GameInputContext.dialogue:
        _handleDialogueInput(value);
        break;

      case GameInputContext.inventory:
      case GameInputContext.journal:
      case GameInputContext.crafting:
      case GameInputContext.map:
      case GameInputContext.settings:
        onContextInput?.call(context, value);
        break;
    }
  }

  void release(GameInput value) {
    input.release(value);
  }

  void _handleGameInput(GameInput value) {
    if (value == GameInput.actionA) {
      onGameActionA();
    }
  }

  void _handleDialogueInput(GameInput value) {
    switch (value) {
      case GameInput.up:
      case GameInput.down:
        onDialogueDirection(value);
        break;

      case GameInput.actionA:
        onDialogueActionA();
        break;

      default:
        break;
    }
  }
}