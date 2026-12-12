import 'package:little_world/game/objects/components/interactive.dart';
import 'package:little_world/game/objects/game_object.dart';
import 'package:little_world/game/objects/characters/game_player.dart';
import 'package:little_world/game/objects/resources/resource_stage.dart';


class ResourceObject extends GameObject
    implements Interactive {

  final List<ResourceStage> stages;

  int _currentStage = 0;

  int get currentStage => _currentStage;


  ResourceObject({
    required super.gridPosition,
    required super.spritePlacement,
    required super.category,
    required super.isStatic,
    required this.stages,
  }) : assert(stages.isNotEmpty);


  @override
  void interact(GameObject interactor) {
    if (!isActive) return;
    if (interactor is! GamePlayer) return;

    // Stage cible
    final stage = stages[_currentStage];

    // Tenter d'ajouter toutes les récompenses
    final success = interactor.inventory.tryAddAll(stage.drops);
    if (!success) return;

    // Distribution des ressources
    //for (final drop in stage.drops) {
    //  interactor.inventory.add(
    //    drop.item,
    //    drop.quantity,
    //  );
    //}

    // Passage au stage suivant
    _currentStage++;

    // Désactiver la ressource épuisée
    if (_currentStage >= stages.length) {
      isActive = false;
    }
  }
}