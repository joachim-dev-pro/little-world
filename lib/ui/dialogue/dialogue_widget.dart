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

  // Couleurs
  static const _background = Color(0xFF253D35);
  static const _border = Color(0xFFD8C49A);
  static const _button = Color(0xFF365548);
  static const _textColor = Colors.white;


  @override
  Widget build(BuildContext context) {
    final hasChoices = choices.isNotEmpty;

    return Container(
      width: double.infinity,
      height: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: _background,
        border: Border.all(
          color: _border,
          width: 2,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Text(
            speakerName,
            style: const TextStyle(
              color: _border,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          Expanded(
            child: Align(
              alignment: Alignment.topLeft,
              child: Text(
                text,
                style: const TextStyle(
                  color: _textColor,
                  fontSize: 14,
                  height: 1.3,
                ),
              ),
            ),
          ),

          const SizedBox(height: 8),


          if (hasChoices)
            ...choices.map(
              (choice) => Padding(
                padding: const EdgeInsets.only(bottom: 5),
                  child: SizedBox(
                    width: double.infinity,
                    child: TextButton(
                      onPressed: () => onSelectChoice(choice),
                      style: TextButton.styleFrom(
                        alignment: Alignment.centerLeft,
                        foregroundColor: _textColor,
                        backgroundColor: _button,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      child: Text(
                        choice.text,
                        style: const TextStyle(fontSize: 13),
                      ),
                    ),
                  ),
                ),
              )
            else
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton(
                  onPressed: onContinue,
                  style: TextButton.styleFrom(
                    foregroundColor: _border,
                    backgroundColor: _button,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                  ),
                  child: const Text(
                    'Suivant  ›',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

            ],
          ),
    );
  }
}