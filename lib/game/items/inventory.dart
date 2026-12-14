import 'dart:collection';
import 'dart:math' as math;

import 'package:little_world/game/items/inventory_slot.dart';
import 'package:little_world/game/items/item_definition.dart';
import 'package:little_world/game/objects/resources/resource_drop.dart';


class Inventory {
  final List<InventorySlot> _slots;

  Inventory({int capacity = 20})
      : assert(capacity > 0),
        _slots = List.generate(capacity, (_) => InventorySlot());


  int get capacity => _slots.length;

  List<InventorySlot> get slots => UnmodifiableListView(_slots);


  // === Quantité d'un objet
  int quantityOf(ItemDefinition item) {
    return _slots
        .where((slot) => slot.item == item)
        .fold(0, (total, slot) => total + slot.quantity);
  }


  /// === Vérifier une quantité
  bool has(ItemDefinition item, int quantity) {
    return quantity > 0 && quantityOf(item) >= quantity;
  }


  /// === Ajouter autant que possible et retourner la quantité ajoutée
  int add(ItemDefinition item, int quantity) {
    if (quantity <= 0) return 0;
    return quantity - _insert(_slots, item, quantity);
  }


  /// === Retirer des objets
  bool remove(ItemDefinition item, int quantity) {
    if (!has(item, quantity)) return false;

    var remaining = quantity;

    for (final slot in _slots) {
      if (remaining == 0) break;
      if (slot.item != item) continue;

      final removed = math.min(remaining, slot.quantity);
      slot.quantity -= removed;
      remaining -= removed;

      if (slot.quantity == 0) slot.clear();
    }

    return true;
  }



  /// === Tout ajouter ou rien :
  /// === inventaire modifié si tout rentre
  bool tryAddAll(List<ResourceDrop> drops) {
    return tryConsumeAndAddAll(drops: drops);

    /*
    final simulated = [
      for (final slot in _slots)
        InventorySlot(
          item: slot.item,
          quantity: slot.quantity,
        ),
    ];

    for (final drop in drops) {
      if (drop.quantity < 0) return false;
      if (drop.quantity == 0) continue;

      if (_insert(simulated, drop.item, drop.quantity) > 0) {
        return false;
      }
    }

    for (var i = 0; i < _slots.length; i++) {
      _slots[i]
        ..item = simulated[i].item
        ..quantity = simulated[i].quantity;
    }

    return true;
    */
  }




  bool tryConsumeAndAddAll({
    ItemDefinition? requiredItem,
    int requiredQuantity = 1,
    required List<ResourceDrop> drops,
  }) {
    if (requiredItem != null && requiredQuantity <= 0) {
      return false;
    }

    final simulated = [
      for (final slot in _slots)
        InventorySlot(
          item: slot.item,
          quantity: slot.quantity,
        ),
    ];

    // 1. Simuler la consommation.
    if (requiredItem != null) {
      if (!_removeFrom(simulated, requiredItem, requiredQuantity)) {
        return false;
      }
    }

    // 2. Simuler l'ajout des récompenses.
    for (final drop in drops) {
      if (drop.quantity <= 0) return false;

      if (_insert(simulated, drop.item, drop.quantity) > 0) {
        return false;
      }
    }

    // 3. Valider : remplacer les vrais emplacements.
    for (var i = 0; i < _slots.length; i++) {
      _slots[i]
        ..item = simulated[i].item
        ..quantity = simulated[i].quantity;
    }

    return true;
  }

  static bool _removeFrom(
    List<InventorySlot> slots,
    ItemDefinition item,
    int quantity,
  ) {
    final available = slots
        .where((slot) => slot.item == item)
        .fold(0, (total, slot) => total + slot.quantity);

    if (quantity <= 0 || available < quantity) {
      return false;
    }

    var remaining = quantity;

    for (final slot in slots) {
      if (remaining == 0) break;
      if (slot.item != item) continue;

      final removed = math.min(remaining, slot.quantity);
      slot.quantity -= removed;
      remaining -= removed;

      if (slot.quantity == 0) slot.clear();
    }

    return true;
  }




  /// === Place [quantity] objets dans [slots]
  /// === et retourne la quantité NON placée
  static int _insert(
    List<InventorySlot> slots,
    ItemDefinition item,
    int quantity,
  ) {
    var remaining = quantity;

    // 1. Compléter les piles existantes
    for (final slot in slots) {
      if (remaining == 0) return 0;
      if (slot.item != item || slot.isFull) continue;

      final added = math.min(remaining, slot.availableSpace);
      slot.quantity += added;
      remaining -= added;
    }

    // 2. Remplir les emplacements
    for (final slot in slots) {
      if (remaining == 0) return 0;
      if (!slot.isEmpty) continue;

      final added = math.min(remaining, item.maxStack);
      slot.item = item;
      slot.quantity = added;
      remaining -= added;
    }

    return remaining;
  }
}