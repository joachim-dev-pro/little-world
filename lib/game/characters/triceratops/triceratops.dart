import '../character_animation_data.dart';
import '../character_animation_type.dart';
import '../character_definition.dart';
import '../character_direction.dart';


class Triceratops {
  static const definition = CharacterDefinition(
    name: 'Triceratops',

    animations: {
 
      // === IDLE ===
      CharacterAnimationType.idle: CharacterAnimationData(
        assetPath: 'assets/images/characters/triceratops/Triceratops_Idle.png',

        frameWidth: 64, frameHeight: 64,
        frameCount: 2, frameDurationMs: 500,

        pivotX: 32, pivotY: 56,

        renderScale: 1.0,

        directionRows: {
          CharacterDirection.down: 0,/*
          CharacterDirection.downRight: 1,
          CharacterDirection.right: 2,
          CharacterDirection.upRight: 3,
          CharacterDirection.up: 4,
          CharacterDirection.upLeft: 5,
          CharacterDirection.left: 6,
          CharacterDirection.downLeft: 7,*/
        },
      ),

      // === RUN ===
      /*
      CharacterAnimationType.run: CharacterAnimationData(
        assetPath: 'assets/images/characters/pietro/Pietro_Run.png',

        frameWidth: 128, frameHeight: 128,
        frameCount: 16, frameDurationMs: 40,
        pivotX: 64, pivotY: 113,
        renderScale: 0.28,

        directionRows: {
          CharacterDirection.down: 0,
          CharacterDirection.downRight: 1,
          CharacterDirection.right: 2,
          CharacterDirection.upRight: 3,
          CharacterDirection.up: 4,
          CharacterDirection.upLeft: 5,
          CharacterDirection.left: 6,
          CharacterDirection.downLeft: 7,
        },
      ),*/
    },
  );
}