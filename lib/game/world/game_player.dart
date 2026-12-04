import 'dart:ui';
import 'package:little_world/game/world/grid_position.dart';


class GamePlayer {
  GridPosition gridPosition;
  Offset renderPosition;

  Offset? _startPosition;
  Offset? _targetPosition;

  double _movementProgress = 0; //...........................entre 0 et 1
  
  static const double straightMovementDuration = 0.15;  //...en secondes

  static const double diagonalMovementDuration =
      straightMovementDuration * 1.41421356237;

  double _currentMovementDuration = straightMovementDuration;

  static const double width = 12; //.........................x size
  static const double height = 12;  //.......................y size

  GamePlayer({
    required this.gridPosition,
  }) : renderPosition = gridPosition.pixels;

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


  /// === Start ===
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


  /// === Anim Update ===
  void update(double deltaTime) {
    if (!isMoving) return;

    _movementProgress += deltaTime / _currentMovementDuration;

    if (_movementProgress >= 1) {
      renderPosition = _targetPosition!;
      _startPosition = null;
      _targetPosition = null;
      _movementProgress = 0;
      return;
    }

    renderPosition = Offset.lerp(
      _startPosition!,
      _targetPosition!,
      _movementProgress,
    )!;
  }
}