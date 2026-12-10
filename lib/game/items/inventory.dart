

import 'package:little_world/game/items/item_definition.dart';

class Inventory {
  final Map<ItemDefinition, int> _items = {};


  // - Quantité d'un objet
  int quantityOf(ItemDefinition item) {
    return _items[item] ?? 0;
  }


  // - Ajouter des objets
  void add(ItemDefinition item, int quantity) {
    if (quantity <= 0) return;

    _items.update(
      item,
      (current) => current + quantity,
      ifAbsent: () => quantity,
    );
  }


  // - Retirer des objets
  bool remove(ItemDefinition item, int quantity) {
    if (quantity <= 0) return false;

    final current = quantityOf(item);

    if (current < quantity) return false;

    final remaining = current - quantity;

    if (remaining == 0) {
      _items.remove(item);
    } else {
      _items[item] = remaining;
    }

    return true;
  }


  // - Vérifier une quantité
  bool has(ItemDefinition item, int quantity) {
    return quantity > 0 && quantityOf(item) >= quantity;
  }


  // - Obtenir une copie des quantités (lecture seule)
  Map<ItemDefinition, int> get items => Map.unmodifiable(_items);
}