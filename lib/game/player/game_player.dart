import 'dart:ui';
import 'package:little_world/items/inventory/inventory.dart';
import 'package:little_world/items/inventory/inventory_slot.dart';
import 'package:little_world/game/world/objects/characters/character_object.dart';
import 'package:little_world/core/geometry/grid_position.dart';
import 'package:little_world/game/player/player_stats.dart';


class GamePlayer extends CharacterObject{
  Offset renderPosition;

  Offset? _startPosition;
  Offset? _targetPosition;

  double _movementProgress = 0; //...entre 0 et 1
  
  static const double movementDuration = 0.15;

  static const double width = 12;
  static const double height = 12;

  // - Stats
  final PlayerStats stats = PlayerStats();


  // - Inventory
  final Inventory inventory = Inventory();

  static const int hotbarSize = 10;
  int _selectedSlotIndex = 0;

  int get selectedSlotIndex => _selectedSlotIndex;

  InventorySlot get selectedSlot =>
      inventory.slots[_selectedSlotIndex];

  void selectSlot(int index) {
    //if (index < 0 || index >= hotbarSize) return;
    if (index >= inventory.capacity) return;

    _selectedSlotIndex = index;
  }


  // - Constructor
  GamePlayer({
    required super.gridPosition,
    required super.character,
  }) : renderPosition = gridPosition.pixels;


  @override
  Offset get position => renderPosition;


  Rect get rect => Rect.fromLTWH(
    renderPosition.dx,
    renderPosition.dy,
    width,
    height,
  );


  Offset get center => Offset(
    renderPosition.dx + width / 2,
    renderPosition.dy + height / 2,
  );


  bool get isMoving => _targetPosition != null;


  /// === MOVEMENT ===
  
  void startMovement(GridPosition destination) {
    if (isMoving) return;

    _startPosition = renderPosition;
    _targetPosition = destination.pixels;
    _movementProgress = 0;

    gridPosition = destination;
  }


  /// === UPDATE ===
  
  @override
  bool update(double deltaTime) {
    var changed = super.update(deltaTime);
    
    if (!isMoving) return changed;

    _movementProgress += deltaTime / movementDuration;

    if (_movementProgress >= 1) {
      renderPosition = _targetPosition!;

      _startPosition = null;
      _targetPosition = null;
      _movementProgress = 0;

      return true;
    }

    renderPosition = Offset.lerp(
      _startPosition!,
      _targetPosition!,
      _movementProgress,
    )!;

    return true;
  }
}