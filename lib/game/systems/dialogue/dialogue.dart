import 'package:little_world/game/systems/dialogue/dialogue_line.dart';


class Dialogue {
  final String id;
  final String startLineId;
  final List<DialogueLine> lines;

  const Dialogue({
    required this.id,
    required this.startLineId,
    required this.lines,
  });


  DialogueLine? getLine(String lineId) {
    for (final line in lines) {
      if (line.id == lineId) {
        return line;
      }
    }

    return null;
  }
}