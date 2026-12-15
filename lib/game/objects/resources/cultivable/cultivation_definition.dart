import 'dart:ui';
import 'package:little_world/game/objects/resources/cultivable/cultivation_step.dart';


class CultivationDefinition {
  final Rect initialPlantSprite;
  final List<CultivationStep> steps;

  const CultivationDefinition({
    required this.initialPlantSprite,
    required this.steps,
  });
}