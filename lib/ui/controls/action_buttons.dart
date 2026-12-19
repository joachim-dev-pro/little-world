import 'package:flutter/material.dart';
import 'package:little_world/game/input/game_input_controller.dart';


class ActionButtons extends StatelessWidget{
  final ValueChanged<GameInput> onPressed;
  final ValueChanged<GameInput> onReleased;

  const ActionButtons({
    super.key,
    required this.onPressed,
    required this.onReleased,
  });


  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildButton(
          input: GameInput.actionB,
          label: 'B',
          color: const Color(0xFF526D83),
        ),

        const SizedBox(width: 16),

        _buildButton(
          input: GameInput.actionA,
          label: 'A',
          color: const Color(0xFF9B554C),
        ),
      ],
    );
  }
  

  Widget _buildButton({
    required GameInput input,
    required String label,
    required Color color,
  }) {
    return GestureDetector(
      onTapDown: (_) => onPressed(input),
      onTapUp: (_) => onReleased(input),
      onTapCancel: () => onReleased(input),
      child: Container(
        width: 58,
        height: 58,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.25),
            width: 3,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.3),
              offset: const Offset(0, 4),
              blurRadius: 4,
            ),
          ],
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}