import 'package:little_world/game/systems/dialogue/dialogue_choice.dart';

class DialogueLine {
  final String id;
  final String text;
  final String? nextLineId;
  final List<DialogueChoice> choices;

  const DialogueLine({
    required this.id,
    required this.text,
    this.nextLineId,
    this.choices = const [],
  });

  bool get hasChoices => choices.isNotEmpty;
}