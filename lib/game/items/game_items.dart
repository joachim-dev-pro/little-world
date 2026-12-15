import 'package:little_world/game/assets/sprites/environment/plant_sprites.dart';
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
    //icon: ItemIcon(
    //  source: VegetationSprites.flowerPink,
    //),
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

  static const seedA = SeedDefinition(
    id: 'seed_a',
    name: 'Graine de plante A',
    maxStack: 99,
    cultivation: CultivationDefinition(
      initialPlantSprite: PlantSprites.plantA4,
      steps: [
        CultivationStep(
          actionLabel: 'Arroser',
          duration: Duration(seconds: 8),
          sprite: PlantSprites.plantA3,
        ),
        CultivationStep(
          actionLabel: 'Arroser',
          duration: Duration(seconds: 8),
          sprite: PlantSprites.plantA2,
        ),
        CultivationStep(
          actionLabel: 'Arroser',
          duration: Duration(seconds: 8),
          sprite: PlantSprites.plantA1,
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

  static const seedB = SeedDefinition(
    id: 'seed_b',
    name: 'Graine de plante B',
    maxStack: 99,
    cultivation: CultivationDefinition(
      initialPlantSprite: PlantSprites.treeA5,
      steps: [
        CultivationStep(
          actionLabel: 'Arroser',
          duration: Duration(seconds: 8),
          sprite: PlantSprites.treeA4,
        ),
        CultivationStep(
          actionLabel: 'Arroser',
          duration: Duration(seconds: 8),
          sprite: PlantSprites.treeA3,
        ),
        CultivationStep(
          actionLabel: 'Arroser',
          duration: Duration(seconds: 8),
          sprite: PlantSprites.treeA2,
        ),
        CultivationStep(
          actionLabel: 'Arroser',
          duration: Duration(seconds: 8),
          sprite: PlantSprites.treeA1,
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