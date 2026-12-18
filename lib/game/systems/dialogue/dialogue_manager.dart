import 'package:little_world/game/systems/dialogue/dialogue.dart';
import 'package:little_world/game/systems/dialogue/dialogue_choice.dart';
import 'package:little_world/game/systems/dialogue/dialogue_line.dart';


class DialogueManager {
  Dialogue? _currentDialogue;
  DialogueLine? _currentLine;

  bool get isActive => _currentDialogue != null;

  Dialogue? get currentDialogue => _currentDialogue;
  DialogueLine? get currentLine => _currentLine;


  /// Start === ///
  bool start(Dialogue dialogue) {
    final startLine = dialogue.getLine(dialogue.startLineId);
    if (startLine == null) return false;

    _currentDialogue = dialogue;
    _currentLine = startLine;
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


  /// Select choice === ///
  bool selectChoice(DialogueChoice choice) {
    if (!isActive || _currentLine == null) return false;
    if (!_currentLine!.choices.contains(choice)) return false;

    final nextLine = _currentDialogue!.getLine(choice.nextLineId);
    if (nextLine == null) return false;

    _currentLine = nextLine;
    return true;
  }


  /// End === ///
  void end() {
    _currentDialogue = null;
    _currentLine = null;
  }
}