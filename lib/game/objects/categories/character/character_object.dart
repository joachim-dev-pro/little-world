import 'package:little_world/game/objects/game_object.dart';


abstract class CharacterObject extends GameObject {

  CharacterObject({
    required super.gridPosition,
    required super.spritePlacement,
  }) : super(
          category: GameObjectCategory.character,
          isStatic: false,
        );
}