import 'package:little_world/game/systems/dialogue/dialogue.dart';
import 'package:little_world/game/systems/dialogue/dialogue_choice.dart';
import 'package:little_world/game/systems/dialogue/dialogue_line.dart';
import 'package:little_world/game/world/objects/characters/npc/npc.dart';


class DialogueManager {
  Dialogue? _currentDialogue;
  DialogueLine? _currentLine;

  Npc? _currentNpc;

  bool get isActive => _currentDialogue != null;

  Dialogue? get currentDialogue => _currentDialogue;
  DialogueLine? get currentLine => _currentLine;

  Npc? get currentNpc => _currentNpc;

  int _selectedChoiceIndex = 0;

  int get selectedChoiceIndex => _selectedChoiceIndex;

  DialogueChoice? get selectedChoice {
    final choices = _currentLine?.choices ?? [];
    if (choices.isEmpty ||
        _selectedChoiceIndex < 0 ||
        _selectedChoiceIndex >= choices.length)
      {return null;}

    return choices[_selectedChoiceIndex];
  }


  /// Start === ///
  bool start(Npc npc) {
    final dialogue = npc.dialogue;
    if (dialogue == null) return false;

    final startLine = dialogue.getLine(dialogue.startLineId);
    if (startLine == null) return false;

    _currentNpc = npc;
    _currentDialogue = dialogue;
    _currentLine = startLine;
    _selectedChoiceIndex = 0;
    return true;
  }


  /// Next line === ///
  void next() {
    if (!isActive || _currentLine == null) return;
    if (_currentLine!.hasChoices) return;

    final nextLineId = _currentLine!.nextLineId;
    if (nextLineId == null) {end(); return;}

    final nextLine = _currentDialogue!.getLine(nextLineId);
    if (nextLine == null) {end(); return;}

    _currentLine = nextLine;
  }

  
  /// Choice selection ///

  void moveSelection(int direction) {
    final choices = _currentLine?.choices ?? [];
    if (choices.isEmpty) return;

    _selectedChoiceIndex =
        (_selectedChoiceIndex + direction) % choices.length;
    
    if (_selectedChoiceIndex < 0) {
      _selectedChoiceIndex += choices.length;
    }
  }
  
  bool selectChoice(DialogueChoice choice) {
    if (!isActive || _currentLine == null) return false;
    if (!_currentLine!.choices.contains(choice)) return false;

    final nextLine = _currentDialogue!.getLine(choice.nextLineId);
    if (nextLine == null) return false;

    _currentLine = nextLine;
    _selectedChoiceIndex = 0;
    return true;
  }


  /// End === ///
  void end() {
    _currentNpc = null;
    _currentDialogue = null;
    _currentLine = null;
    _selectedChoiceIndex = 0;
  }
}