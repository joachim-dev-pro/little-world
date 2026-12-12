import 'package:little_world/game/items/item_definition.dart';


class ResourceDrop {
  final ItemDefinition item;
  final int quantity;

  const ResourceDrop({
    required this.item,
    required this.quantity,
  }) : assert(quantity > 0);
}
