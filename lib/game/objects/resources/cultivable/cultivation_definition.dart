import 'package:little_world/game/objects/resources/cultivable/cultivation_step.dart';
import 'package:little_world/game/utils/sprite_definition.dart';


class CultivationDefinition {
  final SpriteDefinition initialPlantSprite;
  final List<CultivationStep> steps;

  const CultivationDefinition({
    required this.initialPlantSprite,
    required this.steps,
  });
}