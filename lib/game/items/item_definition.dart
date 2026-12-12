import 'package:little_world/game/items/item_icon.dart';


class ItemDefinition {
  final String id;
  final String name;
  final int maxStack;
  final ItemIcon? icon;

  const ItemDefinition({
    required this.id,
    required this.name,
    this.maxStack = 99,
    this.icon,
  }) : assert(maxStack > 0);


  @override
  bool operator ==(Object other) =>
      other is ItemDefinition && other.id == id;

  @override
  int get hashCode => id.hashCode;
}