import 'package:little_world/game/world/objects/game_object.dart';

import 'package:little_world/game/objects/components/collidable.dart';
import 'package:little_world/game/objects/components/interactive.dart';
import 'package:little_world/game/objects/components/animatable.dart';
import 'package:little_world/game/objects/components/renderable.dart';


class WorldObjectManager {
  final List<GameObject> _objects = [];
  List<GameObject> get objects => List.unmodifiable(_objects);

  int get count => _objects.length;


  void add(GameObject object) {
    if (_objects.contains(object)) return;
    _objects.add(object);
  }

  void addAll(Iterable<GameObject> objects) {
    for (final object in objects) {
      add(object);
    }
  }


  void remove(GameObject object) =>
    _objects.remove(object);

  void clear() =>
    _objects.clear();


  Iterable<GameObject> byCategory(GameObjectCategory category) =>
    _objects.where((object) => object.category == category);


  Iterable<GameObject> get staticObjects =>
    _objects.where((object) => object.isStatic);

  Iterable<GameObject> get dynamicObjects =>
    _objects.where((object) => !object.isStatic);


  Iterable<GameObject> get collidableObjects =>
    _objects.where((object) => object is Collidable);

  Iterable<Interactive> get interactiveObjects =>
    _objects.whereType<Interactive>();

  Iterable<Renderable> get renderableObjects =>
    _objects.whereType<Renderable>();

  Iterable<Animatable> get animatableObjects =>
    _objects.whereType<Animatable>();
}