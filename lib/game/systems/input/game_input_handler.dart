import 'game_input_context.dart';
import 'package:little_world/game/input/game_input_controller.dart';


class GameInputHandler {
  final GameInputController input;

  final Map<
      GameInputContext,
      void Function(GameInput)
    >handlers;

  GameInputHandler({
    required this.input,
    required this.handlers,
  });


  void press(GameInputContext context, GameInput value) {
    // Évite de traiter plusieurs fois une même pression.
    if (!input.press(value)) return;

    handlers[context]?.call(value);
  }


  void release(GameInput value) {
    input.release(value);
  }
}