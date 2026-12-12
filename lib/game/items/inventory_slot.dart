import 'package:little_world/game/items/item_definition.dart';


class InventorySlot {
  ItemDefinition? item;
  int quantity;

  InventorySlot({
    this.item,
    this.quantity = 0,
  });


  bool get isEmpty =>
      item == null;


  bool get isFull =>
      item != null &&
      quantity >= item!.maxStack;


  int get availableSpace =>
      item == null
          ? 0
          : item!.maxStack - quantity;


  void clear() {
    item = null;
    quantity = 0;
  }
}