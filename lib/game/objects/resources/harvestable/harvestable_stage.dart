import 'package:little_world/items/item_definition.dart';
import 'package:little_world/items/resources/resource_drop.dart';
import 'package:little_world/assets/sprites/sprite_definition.dart';


class HarvestableStage {
  final SpriteDefinition? sprite;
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