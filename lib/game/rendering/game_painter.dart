import 'dart:math' as math;
import 'dart:ui' as ui;
import 'package:flutter/material.dart';

import 'package:little_world/game/world/game_map.dart';
import 'package:little_world/game/world/game_world.dart';

import 'package:little_world/game/world/objects/game_object.dart';
import 'package:little_world/game/player/game_player.dart';
import 'package:little_world/game/objects/components/interactive.dart';

import 'package:little_world/assets/game_assets.dart';
import 'package:little_world/game/rendering/collision_debug_renderer.dart';

import 'package:little_world/game/camera/game_camera.dart';
import 'package:little_world/ui/hud/hotbar_renderer.dart';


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
  
  static final Paint _groundPaint = Paint()
      ..filterQuality = FilterQuality.none
      ..isAntiAlias = false;


  @override
  void paint(Canvas canvas, Size size) {
    // Fond général
    canvas.drawColor(
      const Color(0xFF172C27),
      BlendMode.src,
    );

    final dpr =  ui.PlatformDispatcher
        .instance.views.first.devicePixelRatio;

    // Echelle en pixels PHYSIQUES
    final physicalFit = math.min(
      size.width * dpr / virtualWidth,
      size.height * dpr / virtualHeight,
    );

    //final physicalScale = physicalFit >= 1
    //    ? physicalFit.floorToDouble()
    //    : physicalFit;

    final physicalScale = physicalFit;

    // Converti en pixels logiques pour le canvas
    final scale = physicalScale / dpr;

    // Centrage de l'écran virtuel
    double snap(double value) => (value * dpr).roundToDouble() / dpr;
    final offsetX = snap((size.width - virtualWidth * scale) / 2);
    final offsetY = snap((size.height - virtualHeight * scale) / 2);

    // Décalage de la camera
    final alignment = camera.getMapAlignmentOffset(world.map);

    final worldOffset = Offset(
      -camera.position.dx * camera.zoom + alignment.dx,
      -camera.position.dy * camera.zoom + alignment.dy,
    );

    final effectiveScale = scale * dpr;

    Offset snapWorldOffset(Offset offset) {
      return Offset(
        (offset.dx * effectiveScale).roundToDouble() / effectiveScale,
        (offset.dy * effectiveScale).roundToDouble() / effectiveScale,
      );
    }

    final cameraOffset = snapWorldOffset(worldOffset);

    canvas.save();
    canvas.translate(offsetX, offsetY);
    canvas.scale(scale);
    canvas.clipRect(const Rect.fromLTWH(0, 0, virtualWidth, virtualHeight));

    canvas.save();
    canvas.translate(cameraOffset.dx, cameraOffset.dy);
    canvas.scale(camera.zoom);
    _drawMap(canvas);
    _drawWorldObjects(canvas);
    canvas.restore();
    
    // Interface indépendante du zoom
    HotbarRenderer.render(canvas, player, assets);
    canvas.restore();
  }


  void _drawMap(Canvas canvas) {
    final image = world.groundLayer.image;
    final mapRect = Rect.fromLTWH(
      0,
      0,
      image.width.toDouble(),
      image.height.toDouble(),
    );

    final visible = camera.worldRect
        .inflate(GameMap.tileSize.toDouble())
        .intersect(mapRect);
    if (visible.isEmpty) return;

    canvas.drawImageRect(image, visible, visible, _groundPaint);
  }


  void _drawWorldObjects(Canvas canvas) {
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