import '../../world/objects/game_object.dart';

abstract interface class Interactive {
  String get interactionLabel;
  
  void interact(GameObject interactor);
}