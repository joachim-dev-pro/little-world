import 'package:flutter/material.dart';
import 'package:little_world/game/input/game_input_controller.dart';
import 'package:little_world/ui/controls/action_buttons.dart';
import 'package:little_world/ui/controls/virtual_dpad.dart';


class GameControls extends StatelessWidget{
  final ValueChanged<GameInput> onPressed;
  final ValueChanged<GameInput> onReleased;

  const GameControls({
    super.key,
    required this.onPressed,
    required this.onReleased,
  });


  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,

          children: [
            VirtualDpad(
              onPressed: onPressed,
              onReleased: onReleased,
            ),

            ActionButtons(
              onPressed: onPressed,
              onReleased: onReleased,
            ),
          ],
        ),
      ),
    );
  }
}