import 'dart:math' as math;
import 'package:flutter/scheduler.dart';
import 'package:flutter/foundation.dart';

import 'package:little_world/entities/characters/character_animation_type.dart';
import 'package:little_world/game/objects/components/interactive.dart';
import 'package:little_world/game/objects/resources/cultivable/cultivable_resource.dart';

import 'package:little_world/game/player/game_player.dart';
import 'package:little_world/game/systems/collision_system.dart';
import 'package:little_world/game/systems/dialogue/dialogue_choice.dart';
import 'package:little_world/game/systems/dialogue/dialogue_manager.dart';
import 'package:little_world/game/systems/interaction_system.dart';
import 'package:little_world/game/camera/game_camera.dart';
import 'package:little_world/game/input/game_input_controller.dart';
import 'package:little_world/game/world/game_world.dart';
import 'package:little_world/game/world/objects/characters/character_object.dart';
import 'package:little_world/game/world/objects/characters/npc/npc.dart';
import 'package:little_world/game/world/objects/game_object.dart';


class GameLoopController {
  final GameWorld world;
  final GamePlayer player;
  final GameCamera camera;
  final GameInputController input;
  final InteractionSystem interactionSystem;
  final DialogueManager dialogueManager;

  late final Ticker _ticker;
  final VoidCallback onChanged;

  Duration _lastTick = Duration.zero;

  Interactive? _interactionTarget;
  Interactive? _pendingInteractionTarget;

  bool _interactRequested = false;
  bool _dialogueAdvanceRequested = false;

  Npc? _currentNpc;


  GameLoopController({
    required TickerProvider vsync,
    required this.world,
    required this.player,
    required this.camera,
    required this.input,
    required this.interactionSystem,
    required this.dialogueManager,
    required this.onChanged,
  }) {
    _ticker = vsync.createTicker(_update);
  }


  bool get isRunning => _ticker.isActive;

  Interactive? get interactionTarget => _interactionTarget;

  Npc? get currentNpc => _currentNpc;

  void start() {
    if (_ticker.isActive) return;

    _lastTick = Duration.zero;
    _ticker.start();
  }

  void stop() {
    if (_ticker.isActive) {
      _ticker.stop();
    }
  }

  void dispose() {
    _ticker.dispose();
  }

  void requestActionA() {
    if (dialogueManager.isActive) {
      _dialogueAdvanceRequested = true;
    } else {
      _interactRequested = true;
    }
  }


  void advanceDialogue() {
    if (!dialogueManager.isActive) return;

    dialogueManager.next();

    if (!dialogueManager.isActive) {
      _currentNpc = null;
      input.clear();
      player.setAnimation(CharacterAnimationType.idle);
    }

    onChanged();
  }


  bool selectDialogueChoice(DialogueChoice choice) {
    final selected = dialogueManager.selectChoice(choice);

    if (selected) {
      onChanged();
    }

    return selected;
  }

  void _update(Duration elapsed) {
    final delta =
        (elapsed - _lastTick).inMicroseconds /
        Duration.microsecondsPerSecond;

    _lastTick = elapsed;

    final dt = math.min(delta, 0.05);

    var changed = false;

    // 1. Mise à jour du joueur
    changed = player.update(dt);

    // 2. Mise à jour des autres personnages
    for (final object in world.objects.byCategory(
      GameObjectCategory.character,
    )) {
      if (object is CharacterObject) {
        changed = object.update(dt) || changed;
      }
    }

    // 3. Mise à jour des ressources cultivables
    for (final object in world.objects.objects) {
      if (object is CultivableResource) {
        changed = object.update(dt) || changed;
      }
    }

    // 4. Dialogue
    if (_dialogueAdvanceRequested) {
      _dialogueAdvanceRequested = false;

      if (dialogueManager.isActive) {
        advanceDialogue();
      }
    }

    // 5. Interaction en attente
    if (_pendingInteractionTarget != null &&
        player.isOneShotAnimationFinished) {
      final target = _pendingInteractionTarget!;

      if (target is Npc && target.dialogue != null) {
        final started = dialogueManager.start(target.dialogue!);

        if (started) {
          _currentNpc = target;
          input.clear();
          player.setAnimation(CharacterAnimationType.idle);
        }
      } else {
        interactionSystem.interact(
          target: target,
          interactor: player,
        );
      }

      _pendingInteractionTarget = null;
      changed = true;
    }

    // 6. Déplacements
    var directionChanged = false;

    if (!dialogueManager.isActive &&
        !player.isMoving &&
        _pendingInteractionTarget == null) {
      final direction = input.movementDirection;

      if (direction != null) {
        if (direction != player.direction) {
          player.direction = direction;
          directionChanged = true;
        }

        final destination = direction.getNextPosition(
          player.gridPosition,
        );

        if (CollisionSystem.canMoveTo(
          player,
          destination,
          world,
        )) {
          player.startMovement(destination);
        }
      }
    }

    // 7. Recherche de la cible d'interaction
    final newTarget = interactionSystem.findTarget(
      world: world,
      interactor: player,
    );

    if (!identical(newTarget, _interactionTarget)) {
      _interactionTarget = newTarget;
      changed = true;
    }

    // 8. Déclenchement d'une interaction
    if (_interactRequested) {
      _interactRequested = false;

      if (!dialogueManager.isActive &&
          !player.isMoving &&
          _pendingInteractionTarget == null &&
          _interactionTarget != null) {
        final started = player.playAnimationOnce(
          CharacterAnimationType.interact,
        );

        if (started) {
          _pendingInteractionTarget = _interactionTarget;
          changed = true;
        }
      }
    }

    // 9. Sélection automatique de l'animation
    if (!dialogueManager.isActive &&
        _pendingInteractionTarget == null) {
      final newAnimation = player.isMoving
          ? CharacterAnimationType.run
          : CharacterAnimationType.idle;

      if (player.currentAnimation != newAnimation) {
        player.setAnimation(newAnimation);
        changed = true;
      }
    }

    // 10. Caméra
    camera.follow(player.center, world.map);

    // 11. Rafraîchissement
    if (changed || directionChanged) {
      onChanged();
    }
  }


  /*void _advanceDialogueWithoutNotification() {
    if (!dialogueManager.isActive) return;

    dialogueManager.next();

    if (!dialogueManager.isActive) {
      _currentNpc = null;
      input.clear();
      player.setAnimation(CharacterAnimationType.idle);
    }
  }*/
}