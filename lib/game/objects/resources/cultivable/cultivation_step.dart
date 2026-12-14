import 'dart:ui';

import 'package:little_world/game/items/item_definition.dart';
import 'package:little_world/game/objects/resources/resource_drop.dart';


class CultivationStep {
  final String actionLabel;

  /// Objet éventuellement nécessaire pour effectuer l'action.
  final ItemDefinition? requiredItem;
  final int requiredQuantity;

  /// Durée d'attente avant de terminer l'étape.
  /// Une durée nulle signifie une étape instantanée.
  final Duration duration;

  /// Sprite affiché lorsque l'étape est terminée.
  /// Si null, conserver le sprite actuel
  final Rect? sprite;

  /// Récompenses obtenues lors de l'action.
  final List<ResourceDrop> drops;

  CultivationStep({
    required this.actionLabel,
    this.requiredItem,
    this.requiredQuantity = 1,
    this.duration = Duration.zero,
    this.sprite,
    this.drops = const [],
  }) : assert(requiredQuantity > 0),
       assert(!duration.isNegative),
       assert(duration == Duration.zero || drops.isEmpty);
}
