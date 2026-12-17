import 'package:little_world/game/items/item_definition.dart';
import 'package:little_world/game/items/item_icon.dart';
import 'package:little_world/game/items/seed_definition.dart';

import 'package:little_world/game/objects/resources/cultivable/cultivation_definition.dart';
import 'package:little_world/game/objects/resources/cultivable/cultivation_step.dart';
import 'package:little_world/game/objects/resources/resource_drop.dart';

import 'package:little_world/game/assets/sprites/environment/vegetal_resources_sprites.dart';


class GameItems {

  // Consumable === //

  static const berryPurple = ItemDefinition(
    id: 'berry_purple',
    name: 'Baie violette',
    maxStack: 99,
    icon: ItemIcon(
      sprite: VegetalResourcesSprites.berryPurple,
    ),
  );

  static const grape = ItemDefinition(
    id: 'grape',
    name: 'Raisin',
    maxStack: 99,
    icon: ItemIcon(
      sprite: VegetalResourcesSprites.grape,
    ),
  );

  static const lemon = ItemDefinition(
    id: 'lemon',
    name: 'Citron',
    maxStack: 99,
    icon: ItemIcon(
      sprite: VegetalResourcesSprites.lemon,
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

  // Seed === //

  static const seedGrape = SeedDefinition(
    id: 'seed_grape',
    name: 'Graine de raisin',
    maxStack: 99,
    icon: ItemIcon(
      sprite: VegetalResourcesSprites.seedGrape,
    ),
    cultivation: CultivationDefinition(
      initialPlantSprite: VegetalResourcesSprites.plantGrape4,
      steps: [
        CultivationStep(
          actionLabel: 'Arroser',
          duration: Duration(seconds: 8),
          sprite: VegetalResourcesSprites.plantGrape3,
        ),
        CultivationStep(
          actionLabel: 'Arroser',
          duration: Duration(seconds: 8),
          sprite: VegetalResourcesSprites.plantGrape2,
        ),
        CultivationStep(
          actionLabel: 'Arroser',
          duration: Duration(seconds: 8),
          sprite: VegetalResourcesSprites.plantGrape1,
        ),
        CultivationStep(
          actionLabel: 'Récolter',
          drops: [
            ResourceDrop(
              item: GameItems.grape,
              quantity: 3,
            ),
          ],
        ),
      ],
    ),
  );

  static const seedBerryPurple = SeedDefinition(
    id: 'seed_berry_purple',
    name: 'Graine de baie violette',
    maxStack: 99,
    /*icon: ItemIcon(
      sprite: VegetalResourcesSprites.seedGrape,
    ),*/
    cultivation: CultivationDefinition(
      initialPlantSprite: VegetalResourcesSprites.treeBerryPurple5,
      steps: [
        CultivationStep(
          actionLabel: 'Arroser',
          duration: Duration(seconds: 8),
          sprite: VegetalResourcesSprites.treeBerryPurple4,
        ),
        CultivationStep(
          actionLabel: 'Arroser',
          duration: Duration(seconds: 8),
          sprite: VegetalResourcesSprites.treeBerryPurple3,
        ),
        CultivationStep(
          actionLabel: 'Arroser',
          duration: Duration(seconds: 8),
          sprite: VegetalResourcesSprites.treeBerryPurple2,
        ),
        CultivationStep(
          actionLabel: 'Arroser',
          duration: Duration(seconds: 8),
          sprite: VegetalResourcesSprites.treeBerryPurple1,
        ),
        CultivationStep(
          actionLabel: 'Récolter',
          drops: [
            ResourceDrop(
              item: GameItems.berryPurple,
              quantity: 3,
            ),
          ],
        ),
      ],
    ),
  );

  static const seedLemon = SeedDefinition(
    id: 'seed_lemon',
    name: 'Graine de citron',
    maxStack: 99,
    icon: ItemIcon(
      sprite: VegetalResourcesSprites.seedLemon,
    ),
    cultivation: CultivationDefinition(
      initialPlantSprite: VegetalResourcesSprites.treeLemon5,
      steps: [
        CultivationStep(
          actionLabel: 'Arroser',
          duration: Duration(seconds: 8),
          sprite: VegetalResourcesSprites.treeLemon4,
        ),
        CultivationStep(
          actionLabel: 'Arroser',
          duration: Duration(seconds: 8),
          sprite: VegetalResourcesSprites.treeLemon3,
        ),
        CultivationStep(
          actionLabel: 'Arroser',
          duration: Duration(seconds: 8),
          sprite: VegetalResourcesSprites.treeLemon2,
        ),
        CultivationStep(
          actionLabel: 'Arroser',
          duration: Duration(seconds: 8),
          sprite: VegetalResourcesSprites.treeLemon1,
        ),
        CultivationStep(
          actionLabel: 'Récolter',
          drops: [
            ResourceDrop(
              item: GameItems.lemon,
              quantity: 3,
            ),
          ],
        ),
      ],
    ),
  );
}