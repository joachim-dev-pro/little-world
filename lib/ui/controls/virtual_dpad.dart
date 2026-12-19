import 'package:flutter/material.dart';
import 'package:little_world/game/input/game_input_controller.dart';


class VirtualDpad extends StatelessWidget {
  final ValueChanged<GameInput> onPressed;
  final ValueChanged<GameInput> onReleased;

  const VirtualDpad({
    super.key,
    required this.onPressed,
    required this.onReleased,
  });


  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 156, height: 156,
      child: Stack(

        children: [
          _buildButton(
            GameInput.up,
            Icons.keyboard_arrow_up,
            Alignment.topCenter,
          ),
          _buildButton(
            GameInput.down,
            Icons.keyboard_arrow_down,
            Alignment.bottomCenter,
          ),
          _buildButton(
            GameInput.left,
            Icons.keyboard_arrow_left,
            Alignment.centerLeft,
          ),
          _buildButton(
            GameInput.right,
            Icons.keyboard_arrow_right,
            Alignment.centerRight,
          ),
        ],
      ),
    );
  }
  

  Widget _buildButton(
    GameInput input,
    IconData icon,
    Alignment alignment,
  ) {
    return Align(
      alignment: alignment,
      child: GestureDetector(
        onTapDown: (_) => onPressed(input),
        onTapUp: (_) => onReleased(input),
        onTapCancel: () => onReleased(input),
        child: Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: const Color(0xFF263D37),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: const Color(0xFF49645A),
              width: 2,
            ),
          ),
          child: Icon(
            icon,
            size: 34,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}