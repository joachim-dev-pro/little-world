import 'package:little_world/game/objects/components/interactive.dart';
import 'package:little_world/game/systems/dialogue/dialogue.dart';
import 'package:little_world/game/world/objects/characters/character_object.dart';
import 'package:little_world/game/world/objects/game_object.dart';


class Npc extends CharacterObject
    implements Interactive {
  
  final String id;
  final String name;
  final Dialogue? dialogue;


  Npc({
    required this.id,
    required this.name,
    required super.gridPosition,
    required super.character,
    this.dialogue,
  });


  @override
  String get interactionLabel => 'Parler à $name';

  @override
  void interact(GameObject interactor) {
    // Démarrer le dialogue
  }
}