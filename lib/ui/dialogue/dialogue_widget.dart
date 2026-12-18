import 'package:flutter/material.dart';
import 'package:little_world/game/systems/dialogue/dialogue_choice.dart';


class DialogueWidget extends StatelessWidget {
  final String speakerName;
  final String text;
  final List<DialogueChoice> choices;
  final VoidCallback onContinue;
  final void Function(DialogueChoice choice) onSelectChoice;

  const DialogueWidget({
    super.key,
    required this.speakerName,
    required this.text,
    this.choices = const [],
    required this.onContinue,
    required this.onSelectChoice,
  });


  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 20, right: 20, bottom: 20,
      //child: GestureDetector(
        //onTap: onContinue,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF253D35),
          border: Border.all(
            color: const Color(0xFFD8C49A),
            width: 2,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              speakerName,
              style: const TextStyle(
                color: Color(0xFFD8C49A),
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 12),

            if (choices.isNotEmpty)
              ...choices.map(
                (choice) => Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: SizedBox(
                    width: double.infinity,
                    child: TextButton(
                      onPressed: () => onSelectChoice(choice),
                      style: TextButton.styleFrom(
                        alignment: Alignment.centerLeft,
                        foregroundColor: Colors.white,
                        backgroundColor: const Color(0xFF365548),
                      ),
                      child: Text(choice.text),
                    ),
                  ),
                ),
              )
            else
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton(
                  onPressed: onContinue,
                  child: const Text(
                    'E - Continuer',
                    style: TextStyle(
                      color: Color(0xFFD8C49A),
                    ),
                  ),
                ),
              ),



              /*const Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'E - Continuer',
                  style: TextStyle(
                    color: Color(0xFFD8C49A),
                    fontSize: 11,
                  ),
                ),
              ),
              */
            ],
          ),
        ),
    );
  }
}