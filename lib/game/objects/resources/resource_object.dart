import 'package:little_world/game/objects/resources/resource_drop.dart';
import 'package:little_world/game/objects/components/interactive.dart';
import 'package:little_world/game/objects/game_object.dart';
import 'package:little_world/game/objects/characters/game_player.dart';


class ResourceObject extends GameObject
    implements Interactive {

  final List<ResourceDrop> drops;


  ResourceObject({
    required super.gridPosition,
    required super.spritePlacement,
    required super.category,
    required super.isStatic,
    required this.drops,
  });


  @override
  void interact(GameObject interactor) {
    if (!isActive) return;
    if (interactor is! GamePlayer) return;

    // Distribution des ressources
    for (final drop in drops) {
      interactor.inventory.add(
        drop.item,
        drop.quantity,
      );
    }

    // La ressource est épuisée
    isActive = false;
  }
}