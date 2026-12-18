import 'package:little_world/game/world/objects/game_object.dart';


class ResourceObject extends GameObject {

  ResourceObject({
    required super.gridPosition,
    required super.spritePlacement,
  }) : super(
          category: GameObjectCategory.resource,
          isStatic: true,
        );
}