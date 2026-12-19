import 'package:little_world/core/geometry/movement_direction.dart';


enum GameInput {
  up,
  down,
  left,
  right,
  actionA,
  actionB,
  //start,
  //select,
}


class GameInputController {
  final Set<GameInput> _pressedInputs = {};

  bool press(GameInput input) {
    return _pressedInputs.add(input);
  }

  void release(GameInput input) {
    _pressedInputs.remove(input);
  }

  bool isPressed(GameInput input) {
    return _pressedInputs.contains(input);
  }

  void clear() {
    _pressedInputs.clear();
  }

  MovementDirection? get movementDirection {
    if (isPressed(GameInput.up))
      {return MovementDirection.up;}

    if (isPressed(GameInput.down))
      {return MovementDirection.down;}

    if (isPressed(GameInput.left))
      {return MovementDirection.left;}

    if (isPressed(GameInput.right))
      {return MovementDirection.right;}

    return null;
  }
}
