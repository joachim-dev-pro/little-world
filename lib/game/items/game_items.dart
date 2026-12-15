import 'package:little_world/game/assets/sprites/environment/vegetation_sprites.dart';

import 'package:little_world/game/items/item_definition.dart';
import 'package:little_world/game/items/item_icon.dart';
import 'package:little_world/game/items/seed_definition.dart';

import 'package:little_world/game/objects/resources/cultivable/cultivation_definition.dart';
import 'package:little_world/game/objects/resources/cultivable/cultivation_step.dart';
import 'package:little_world/game/objects/resources/resource_drop.dart';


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

  static const seed = SeedDefinition(
    id: 'seed',
    name: 'Graine',
    maxStack: 99,
    cultivation: CultivationDefinition(
      initialPlantSprite: VegetationSprites.flowerPinkStage3,
      steps: [
        CultivationStep(
          actionLabel: 'Arroser',
          duration: Duration(seconds: 30),
          sprite: VegetationSprites.flowerPinkStage2,
        ),
        CultivationStep(
          actionLabel: 'Arroser',
          duration: Duration(seconds: 30),
          sprite: VegetationSprites.flowerPink,
        ),
        CultivationStep(
          actionLabel: 'Récolter',
          drops: [
            ResourceDrop(
              item: GameItems.berry,
              quantity: 3,
            ),
          ],
        ),
      ],
    ),
  );
}