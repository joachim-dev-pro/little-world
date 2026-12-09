import 'dart:math' as math;

import 'package:little_world/game/world/game_world.dart';

import 'package:little_world/game/objects/game_object.dart';
import 'package:little_world/game/objects/components/interactive.dart';


class InteractionSystem {
  static const double interactionRange = 24;

  Interactive? findTarget({
    required GameWorld world,
    required GameObject interactor,
  }) {
    Interactive? closest;
    double closestDistance = double.infinity;

    for (final object in world.objects.objects) {
      if (!object.isActive) continue;
      
      if (object is! Interactive) continue;
      if (identical(object, interactor)) continue;

      final distance = _distanceBetween(object, interactor);

      if (distance > interactionRange) continue;
      if (distance >= closestDistance) continue;

      closest = object;
      closestDistance = distance;
    }

    return closest;
  }


  double _distanceBetween(
    GameObject a,
    GameObject b,
  ) {
    final centerA = a.bounds.center;
    final centerB = b.bounds.center;

    final dx = centerA.dx - centerB.dx;
    final dy = centerA.dy - centerB.dy;

    return math.sqrt(dx * dx + dy * dy);
  }


  void interact({
    required Interactive? target,
    required GameObject interactor,
  }) {
    target?.interact(interactor);
  }
}