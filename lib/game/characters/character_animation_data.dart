import 'package:little_world/game/characters/character_direction.dart';

class CharacterAnimationData{
  final String assetPath;

  final int frameWidth;
  final int frameHeight;

  final int frameCount;
  final int frameDurationMs;

  final double pivotX;
  final double pivotY;

  final double renderScale;

  final Map<CharacterDirection, int> directionRows;
  final Map<CharacterDirection, double> directionRotations;

  const CharacterAnimationData({
    required this.assetPath,
    required this.frameWidth,
    required this.frameHeight,
    required this.frameCount,
    required this.frameDurationMs,
    required this.pivotX,
    required this.pivotY,
    required this.renderScale,
    required this.directionRows,
    this.directionRotations = const{},
  });
}