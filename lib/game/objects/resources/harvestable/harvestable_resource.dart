import 'package:little_world/game/objects/characters/game_player.dart';
import 'package:little_world/game/objects/components/interactive.dart';
import 'package:little_world/game/objects/game_object.dart';
import 'package:little_world/game/objects/resources/resource_object.dart';
import 'package:little_world/game/objects/resources/harvestable/harvestable_stage.dart';


abstract class HarvestableResource extends ResourceObject
    implements Interactive {
  final List<HarvestableStage> stages;

  int _currentStage = 0;

  int get currentStage => _currentStage;

  HarvestableResource({
    required super.gridPosition,
    required super.spritePlacement,
    required List<HarvestableStage> stages,
  }) :
      stages = List.unmodifiable(stages),
      assert(stages.isNotEmpty);


  @override
  String get interactionLabel {
    if (!isActive || _currentStage >= stages.length) {
      return '';
    }

    return stages[_currentStage].actionLabel;
  }
  

  @override
  void interact(GameObject interactor) {
    if (!isActive) return;
    if (interactor is! GamePlayer) return;
    if (_currentStage >= stages.length) return;

    final stage = stages[_currentStage];

    final success = interactor.inventory.tryConsumeAndAddAll(
      requiredItem: stage.requiredItem,
      requiredQuantity: stage.requiredQuantity,
      drops: stage.drops,
    );

    if (!success) return;

    /*
    // Vérifier les objets nécessaires.
    if (stage.requiredItem != null) {
      if (!interactor.inventory.has(
        stage.requiredItem!,
        stage.requiredQuantity,
      )) {
        return;
      }
    }
    

    // Vérifier que tous les drops peuvent être ajoutés.
    if (!interactor.inventory.tryAddAll(stage.drops)) {
      return;
    }

    // Consommer les objets nécessaires.
    if (stage.requiredItem != null) {
      interactor.inventory.remove(
        stage.requiredItem!,
        stage.requiredQuantity,
      );
    }
    */

    // Passer à l'étape suivante.
    _currentStage++;

    // Désactiver la ressource lorsqu'elle est épuisée.
    if (_currentStage >= stages.length) {
      isActive = false;
    }
  }
}
