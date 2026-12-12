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
  String get interactionLabel =>
      isActive && _currentStage < stages.length
          ? stages[_currentStage].actionLabel
          : '';


  @override
  void interact(GameObject interactor) {
    if (!isActive) return;
    if (interactor is! GamePlayer) return;
    if (_currentStage >= stages.length) return;

    // Stage cible
    final stage = stages[_currentStage];

    // Vérifier les resources nécessaires
    if (stage.requiredItem != null) {
      if (!interactor.inventory.has(
        stage.requiredItem!,
        stage.requiredQuantity,
      ))
        {return;}
    }

    // Tenter d'ajouter toutes les récompenses
    if (!interactor.inventory.tryAddAll(stage.drops))
      {return;}

    // Consommer les resources nécessaires
    if (stage.requiredItem != null) {
      interactor.inventory.remove(
        stage.requiredItem!,
        stage.requiredQuantity,
      );
    }

    // Passage a l'état suivant
    _currentStage++;

    // Désactiver la ressource (si épuisée)
    if (_currentStage >= stages.length) {
      isActive = false;
    }
  }
}