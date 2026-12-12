import 'dart:math' as math;
import 'dart:ui' as ui;
import 'package:flutter/material.dart';

import 'package:little_world/game/world/game_map.dart';
import 'package:little_world/game/world/game_world.dart';

import 'package:little_world/game/objects/game_object.dart';
import 'package:little_world/game/objects/characters/game_player.dart';
import 'package:little_world/game/objects/components/interactive.dart';

import 'package:little_world/game/assets/game_assets.dart';
import 'package:little_world/game/systems/collision/collision_debug_renderer.dart';

import 'package:little_world/game/rendering/game_camera.dart';
import 'package:little_world/game/rendering/hotbar_renderer.dart';
import 'package:little_world/game/rendering/ground/ground_resolver.dart';


class GamePainter extends CustomPainter {
  GamePainter({
    this.showCollisionDebug = false,

    required this.world,
    required this.camera,
    required this.player,
    required this.assets,

    required this.interactionTarget,
  });

  final bool showCollisionDebug;

  final GameWorld world;
  final GameCamera camera;
  final GamePlayer player;
  final GameAssets assets;
  
  static const double virtualWidth = 320;
  static const double virtualHeight = 180;

  final Interactive? interactionTarget;

  late final GroundResolver groundResolver =
      GroundResolver(world.map);

  //final Paint _paint = Paint()
    //..isAntiAlias = false;
  //


  Offset get _cameraOffset {
    final alignment = camera.getMapAlignmentOffset(world.map);

    return Offset(
      (-camera.position.dx + alignment.dx).roundToDouble(),
      (-camera.position.dy + alignment.dy).roundToDouble(),
    );
  }


  @override
  void paint(Canvas canvas, Size size) {
    // Fond général
    canvas.drawColor(
      const Color(0xFF172C27),
      BlendMode.src,
    );

    final dpr =
        ui.PlatformDispatcher
        .instance.views.first.devicePixelRatio;

    // Echelle en pixels PHYSIQUES
    final physicalFit = math.min(
      size.width * dpr / virtualWidth,
      size.height * dpr / virtualHeight,
    );

    final physicalScale = physicalFit >= 1
        ? physicalFit.floorToDouble()
        : physicalFit;

    // Converti en pixels logiques pour le canvas
    final scale = physicalScale / dpr;

    // Centrage arrondi au pixel physique
    double snap(double v) => (v * dpr).roundToDouble() / dpr;
    final offsetX = snap((size.width - virtualWidth * scale) / 2);
    final offsetY = snap((size.height - virtualHeight * scale) / 2);

    canvas.save();
    canvas.translate(offsetX, offsetY);
    canvas.scale(scale);

    canvas.clipRect(
      const Rect.fromLTWH(
        0,
        0,
        virtualWidth,
        virtualHeight,
      ),
    );
    
    _drawMap(canvas);
    _drawWorldObjects(canvas);

    HotbarRenderer.render(
      canvas,
      player,
      assets,
    );

    canvas.restore();
  }


  void _drawMap(Canvas canvas) {
    const tileSize = GameMap.tileSize;

    final offset = _cameraOffset;

    // Déterminer les tiles visibles
    final startX = camera.firstTileX.clamp(0, world.map.width).toInt();
    final startY = camera.firstTileY.clamp(0, world.map.height).toInt();
    final endX = camera.endTileX.clamp(0, world.map.width).toInt();
    final endY = camera.endTileY.clamp(0, world.map.height).toInt();

    for (int y = startY; y < endY; y++) {
      for (int x = startX; x < endX; x++) {
        final rect = Rect.fromLTWH(
          x * tileSize.toDouble() + offset.dx,
          y * tileSize.toDouble() + offset.dy,
          tileSize.toDouble(),
          tileSize.toDouble(),
        );

        assets.groundSheet.draw(
          canvas,
          source: groundResolver.resolve(x, y),
          destination: rect,
        );
      }
    }
  }


  void _drawWorldObjects(Canvas canvas) {
    final offset = _cameraOffset;

    canvas.save();
    canvas.translate(offset.dx, offset.dy);

    final objects = world.objects.renderableObjects.toList()
      ..add(player);

    objects.sort((a, b) {
      final objectA = a as GameObject;
      final objectB = b as GameObject;

      return objectA.depth.compareTo(objectB.depth);
    });

    for (final object in objects) {
      object.render(canvas, assets);
    }

    if (interactionTarget != null) {
      _drawInteractionHint(canvas);
    }

    if (showCollisionDebug) {
      CollisionDebugRenderer.render(canvas, world);
    }

    canvas.restore();
  }




  // Interaction UI
  void _drawInteractionHint(Canvas canvas) {
    final target = interactionTarget;
    if (target == null) return;

    final label = 'E - ${target.interactionLabel}';

    final textSpan = TextSpan(
      text: label,
      style: const TextStyle(
        color: Color(0xFFFFFFFF),
        fontSize: 8,
        fontFamily: 'Arial',
        fontWeight: FontWeight.bold,
      ),
    );

    final textPainter = TextPainter(
      text: textSpan,
      textDirection: TextDirection.ltr,
    );

    textPainter.layout();

    // Position centrée au-dessus du joueur.
    final position = Offset(
      player.bounds.center.dx - textPainter.width / 2,
      player.bounds.top - textPainter.height - 4,
    );

    // Petit fond sombre pour améliorer la lisibilité.
    final background = Rect.fromLTWH(
      position.dx - 3,
      position.dy - 2,
      textPainter.width + 6,
      textPainter.height + 4,
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(background, const Radius.circular(2)),
      Paint()..color = const Color(0xDD172C27),
    );

    textPainter.paint(canvas, position);
  }








  @override
  bool shouldRepaint(covariant GamePainter oldDelegate) {
    return true;
        //oldDelegate.grassSheet != grassSheet ||
        //oldDelegate.dirtSheet != dirtSheet ||
        //oldDelegate.waterSheet != waterSheet;
  }
}