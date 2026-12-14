import 'dart:ui';

import 'package:little_world/game/objects/characters/game_player.dart';
import 'package:little_world/game/objects/components/interactive.dart';
import 'package:little_world/game/objects/game_object.dart';
import 'package:little_world/game/objects/resources/cultivable/cultivation_step.dart';
import 'package:little_world/game/objects/resources/resource_object.dart';


abstract class CultivableResource extends ResourceObject
    implements Interactive {

  final List<CultivationStep> steps;

  /// Sprite affiché avant la première action.
  Rect? _currentSprite;

  /// Index de la prochaine action à effectuer.
  int _currentStep = 0;
  int get currentStep => _currentStep;

  Rect? get currentSprite => _currentSprite;

  /// Temps restant avant la fin de l'étape en cours.
  double _remainingSeconds = 0;

  bool get isWaiting => _remainingSeconds > 0;

  final bool deactivateWhenComplete;

  CultivableResource({
    required super.gridPosition,
    required super.spritePlacement,
    required List<CultivationStep> steps,
    Rect? initialSprite,
    this.deactivateWhenComplete = false,
  })  : steps = List.unmodifiable(steps),
        _currentSprite = initialSprite {
    assert(steps.isNotEmpty);
  }


  @override
  String get interactionLabel {
    if (!isActive || isWaiting || _currentStep >= steps.length) {
      return '';
    }

    return steps[_currentStep].actionLabel;
  }
  

  @override
  void interact(GameObject interactor) {
    if (!isActive || isWaiting) return;
    if (interactor is! GamePlayer) return;
    if (_currentStep >= steps.length) return;

    final step = steps[_currentStep];
    final inventory = interactor.inventory;

    if (step.duration > Duration.zero) {
      // On vérifie puis consomme les objets nécessaires.
      if (step.requiredItem != null) {
        final success = inventory.remove(
          step.requiredItem!,
          step.requiredQuantity,
        );

        if (!success) return;
      }

      // L'action démarre : le joueur devra attendre.
      _remainingSeconds =
          step.duration.inMicroseconds / Duration.microsecondsPerSecond;

      return;
    }

    // Action instantanée : consommation et récompenses
    // sont réalisées dans une seule opération.
    final success = inventory.tryConsumeAndAddAll(
      requiredItem: step.requiredItem,
      requiredQuantity: step.requiredQuantity,
      drops: step.drops,
    );

    if (!success) return;

    _completeStep(step);
  }

  /// À appeler depuis la boucle de jeu.
  /// Retourne true lorsqu'un changement visuel ou d'état survient.
  bool update(double deltaTime) {
    if (!isActive || !isWaiting) return false;

    _remainingSeconds -= deltaTime;

    if (_remainingSeconds > 0) return false;

    _remainingSeconds = 0;

    final step = steps[_currentStep];
    _completeStep(step);

    return true;
  }

  void _completeStep(CultivationStep step) {
    _currentSprite = step.sprite ?? _currentSprite;
    _currentStep++;

    if (_currentStep >= steps.length && deactivateWhenComplete) {
      isActive = false;
    }
  }
}
