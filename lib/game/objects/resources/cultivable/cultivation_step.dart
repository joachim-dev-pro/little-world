import 'dart:ui';

import 'package:little_world/game/items/item_definition.dart';
import 'package:little_world/game/objects/resources/resource_drop.dart';


class CultivationStep {
  final String actionLabel;
  final Rect? sprite;

  final Duration duration;

  final ItemDefinition? requiredItem;
  final int requiredQuantity;
  
  final List<ResourceDrop> drops;

  const CultivationStep({
    required this.actionLabel,
    this.requiredItem,
    this.requiredQuantity = 1,
    this.duration = Duration.zero,
    this.sprite,
    this.drops = const [],
  }) : assert(requiredQuantity > 0);
}
