import 'dart:ui';

import 'package:little_world/game/items/item_definition.dart';
import 'package:little_world/game/objects/resources/resource_drop.dart';


class HarvestableStage {
  final Rect? sprite;
  final String actionLabel;

  final ItemDefinition? requiredItem;
  final int requiredQuantity;

  final List<ResourceDrop> drops;

  const HarvestableStage({
    this.sprite,
    required this.actionLabel,
    this.requiredItem,
    this.requiredQuantity = 1,
    this.drops = const [],
  }) : assert(requiredQuantity > 0);
}