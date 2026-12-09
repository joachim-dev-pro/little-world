import '../game_object.dart';

abstract interface class Interactive implements GameObject {
  void interact(GameObject interactor);
}