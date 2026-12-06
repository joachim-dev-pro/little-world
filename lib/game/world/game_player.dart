import 'dart:ui';
import 'package:little_world/game/objects/categories/character/character_object.dart';
import 'package:little_world/game/world/grid_position.dart';


class GamePlayer extends CharacterObject{
  Offset renderPosition;

  Offset? _startPosition;
  Offset? _targetPosition;

  double _movementProgress = 0; //...entre 0 et 1
  
  static const double straightMovementDuration = 0.15;

  static const double diagonalMovementDuration =
      straightMovementDuration * 1.41421356237;

  double _currentMovementDuration = straightMovementDuration;

  static const double width = 12;
  static const double height = 12;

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
  
  void startMovement(
    GridPosition destination, {
      bool diagonal = false,
  }) {
    if (isMoving) return;

    _startPosition = renderPosition;
    _targetPosition = destination.pixels;
    _movementProgress = 0;

    _currentMovementDuration = diagonal
        ? diagonalMovementDuration
        : straightMovementDuration;

    gridPosition = destination;
  }


  /// === UPDATE ===
  
  @override
  bool update(double deltaTime) {
    var changed = super.update(deltaTime);
    
    if (!isMoving) return changed;

    _movementProgress +=
        deltaTime / _currentMovementDuration;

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