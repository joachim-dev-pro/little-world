import 'package:little_world/items/item_definition.dart';
import 'package:little_world/items/resources/resource_drop.dart';
import 'package:little_world/assets/sprites/sprite_definition.dart';


class CultivationStep {
  final String actionLabel;
  final SpriteDefinition? sprite;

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
