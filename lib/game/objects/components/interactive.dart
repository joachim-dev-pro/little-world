import '../game_object.dart';

abstract interface class Interactive /*implements GameObject*/ {
  String get interactionLabel;
  
  void interact(GameObject interactor);
}