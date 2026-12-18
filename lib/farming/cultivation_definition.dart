import 'package:little_world/farming/cultivation_step.dart';
import 'package:little_world/assets/sprites/sprite_definition.dart';


class CultivationDefinition {
  final SpriteDefinition initialPlantSprite;
  final List<CultivationStep> steps;

  const CultivationDefinition({
    required this.initialPlantSprite,
    required this.steps,
  });
}