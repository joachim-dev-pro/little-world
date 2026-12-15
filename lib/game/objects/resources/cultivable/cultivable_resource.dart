import 'package:little_world/game/objects/characters/game_player.dart';
import 'package:little_world/game/objects/game_object.dart';
import 'package:little_world/game/objects/components/interactive.dart';

import 'package:little_world/game/objects/resources/cultivable/cultivation_definition.dart';
import 'package:little_world/game/objects/resources/cultivable/cultivation_step.dart';
import 'package:little_world/game/objects/resources/resource_object.dart';

import 'package:little_world/game/items/seed_definition.dart';
import 'package:little_world/game/utils/sprite_definition.dart';


abstract class CultivableResource extends ResourceObject
    implements Interactive {

  CultivationDefinition? _cultivation;

  int _currentStep = 0;
  int get currentStep => _currentStep;

  SpriteDefinition? _currentSprite;
  SpriteDefinition? get currentSprite => _currentSprite;

  double _remainingSeconds = 0;
  bool get isWaiting => _remainingSeconds > 0;

  bool get isPlanted => _cultivation != null;

  CultivableResource({
    required super.gridPosition,
    required super.spritePlacement,
  });


  @override
  String get interactionLabel {
    if (!isActive || isWaiting) return '';
    if (!isPlanted) return 'Planter';

    final steps = _cultivation!.steps;
    if (_currentStep >= steps.length) return '';

    return steps[_currentStep].actionLabel;
  }
  

  @override
  void interact(GameObject interactor) {
    if (!isActive || isWaiting) return;
    if (interactor is! GamePlayer) return;

    // 1. Plantation
    if (!isPlanted) {
      _plant(interactor);
      return;
    }

    // 2. Progression de la culture
    final steps = _cultivation!.steps;
    if (_currentStep >= steps.length) return;

    final step = steps[_currentStep];
    final inventory = interactor.inventory;

    // Action avec delay
    if (step.duration > Duration.zero) {
      if (step.requiredItem != null) {
        final success = inventory.remove(
          step.requiredItem!,
          step.requiredQuantity,
        );

        if (!success) return;
      }

      _remainingSeconds =
          step.duration.inMicroseconds /
          Duration.microsecondsPerSecond;

      return;
    }

    // Action instantanée
    final success = inventory.tryConsumeAndAddAll(
      requiredItem: step.requiredItem,
      requiredQuantity: step.requiredQuantity,
      drops: step.drops,
    );

    if (!success) return;

    _completeStep(step);
  }


  // === Planter une graine
  void _plant(GamePlayer player) {
    final selectedItem = player.selectedSlot.item;
    if (selectedItem is! SeedDefinition) return;

    final success = player.inventory.remove(selectedItem, 1);
    if (!success) return;

    _cultivation = selectedItem.cultivation;
    _currentSprite = _cultivation!.initialPlantSprite;
    _currentStep = 0;
  }


  // === Changement visuel ou d'état
  bool update(double deltaTime) {
    if (!isActive || !isWaiting) return false;

    _remainingSeconds -= deltaTime;
    if (_remainingSeconds > 0) return false;
    _remainingSeconds = 0;

    final step = _cultivation!.steps[_currentStep];
    _completeStep(step);

    return true;
  }


  // === Progression d'état
  void _completeStep(CultivationStep step) {
    _currentSprite = step.sprite ?? _currentSprite;
    _currentStep++;

    // Dernier état (fin)
    if (_currentStep >= _cultivation!.steps.length) {
      _reset();
    }
  }


  // === Reinit
  void _reset() {
    _cultivation = null;
    _currentSprite = null;
    _currentStep = 0;
    _remainingSeconds = 0;
  }
}
