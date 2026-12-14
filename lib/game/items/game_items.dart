import 'package:little_world/game/assets/sprites/environment/vegetation_sprites.dart';
import 'package:little_world/game/items/item_definition.dart';
import 'package:little_world/game/items/item_icon.dart';


class GameItems {
  static const berry = ItemDefinition(
    id: 'berry',
    name: 'Baie',
    maxStack: 99,
    icon: ItemIcon(
      source: VegetationSprites.flowerPink,
    ),
  );

  static const wood = ItemDefinition(
    id: 'wood',
    name: 'Bois',
    maxStack: 99,
  );

  static const stone = ItemDefinition(
    id: 'stone',
    name: 'Pierre',
    maxStack: 99,
  );

  static const seed = ItemDefinition(
    id: 'seed',
    name: 'Graine',
    maxStack: 99,
  );
}