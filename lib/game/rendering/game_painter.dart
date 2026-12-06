import 'dart:math' as math;
import 'package:flutter/material.dart';

import 'package:little_world/game/rendering/game_assets.dart';
import 'package:little_world/game/rendering/sprite_sheet.dart';

import 'package:little_world/game/rendering/ground_overlay.dart';
import 'package:little_world/game/rendering/ground_sprite_selector.dart';
import 'package:little_world/game/rendering/ground_transition_selector.dart';

import 'package:little_world/game/world/game_map.dart';
import 'package:little_world/game/world/game_world.dart';
import 'package:little_world/game/world/tile.dart';
import 'package:little_world/game/world/game_player.dart';

import 'package:little_world/game/collision/collision_debug_renderer.dart';
import 'package:little_world/game/objects/game_object.dart';
import 'package:little_world/game/camera/game_camera.dart';


class GamePainter extends CustomPainter {
  GamePainter({
    this.showCollisionDebug = false,

    this.grassSheet,
    this.dirtSheet,
    this.waterSheet,

    required this.world,
    required this.camera,
    required this.player,
    required this.assets,
  });

  final bool showCollisionDebug;

  final SpriteSheet? grassSheet;
  final SpriteSheet? dirtSheet;
  final SpriteSheet? waterSheet;

  final GameWorld world;
  final GameCamera camera;
  final GamePlayer player;
  final GameAssets assets;
  
  static const double virtualWidth = 320;
  static const double virtualHeight = 180;

  late final GroundTransitionSelector transitionSelector
      = GroundTransitionSelector(
        world.map,
        grassSheet,
        dirtSheet,
        waterSheet,
      );

  final Paint _paint = Paint()
    ..isAntiAlias = false;
  //


  @override
  void paint(Canvas canvas, Size size) {
    // Fond général
    canvas.drawColor(
      const Color(0xFF172C27),
      BlendMode.src,
    );

    // Calcul de l'échelle
    final fitScale = math.min(
      size.width / virtualWidth,
      size.height / virtualHeight,
    );

    final scale = fitScale >= 1
        ? fitScale.floorToDouble()
        : fitScale;

    // Centrage de la scène
    final offsetX = (size.width - virtualWidth * scale) / 2;
    final offsetY = (size.height - virtualHeight * scale) / 2;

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

    // Dessin de la carte
    _drawMap(canvas);
    _drawWorldObjects(canvas);

    canvas.restore();
  }


  void _drawMap(Canvas canvas) {
    const tileSize = GameMap.tileSize;

    // Décalage de centrage si la carte est plus pette que l'écran
    final alignment = camera.getMapAlignmentOffset(world.map);

    // Déterminer les tiles visibles
    final startX = camera.firstTileX
        .clamp(0, world.map.width)
        .toInt();

    final startY = camera.firstTileY
        .clamp(0, world.map.height)
        .toInt();

    final endX = camera.endTileX
        .clamp(0, world.map.width)
        .toInt();

    final endY = camera.endTileY
        .clamp(0, world.map.height)
        .toInt();
    
    final visibleWidth = endX - startX;
    final visibleHeight = endY - startY;

    // Stockage des overlays uniquement pour les tiles visibles
    final overlays = List<List<GroundOverlay?>>.generate(
      visibleHeight,
      (_) => List<GroundOverlay?>.filled(visibleWidth, null),
    );


    // 1. DESSIN DES SOLS
    for (int y = startY; y < endY; y++) {
      for (int x = startX; x < endX; x++) {
        final tile = world.map.tileAt(x, y);

        final overlay = transitionSelector.getOverlay(tile, x, y);
        overlays[y - startY][x - startX] = overlay;

        final baseType = overlay?.baseType ?? tile;

        // Conversion coordonnées monde -> coordonnées écran
        final rect = Rect.fromLTWH(
          x * tileSize.toDouble() -
              camera.position.dx +
              alignment.dx,
          y * tileSize.toDouble() -
              camera.position.dy +
              alignment.dy,
          tileSize.toDouble(),
          tileSize.toDouble(),
        );

        final sprite = GroundSpriteSelector.getBaseSprite(
          tile, x, y,
          overlay: overlay,
        );

        final sheet = switch (baseType) {
          TileType.grass => grassSheet,
          TileType.dirt => dirtSheet,
          TileType.water => waterSheet,
        };

        if (sprite != null && sheet != null) {
          sheet.draw(
            canvas,
            source: sprite,
            destination: rect,
          );
        } else {
          _paint.color = baseType.color;
          canvas.drawRect(rect, _paint);
        }
      }
    }


    // 2. DESSIN DES BORDURES
    for (int y = startY; y < endY; y++) {
      for (int x = startX; x < endX; x++) {

        final overlay = overlays[y - startY][x - startX];
        if (overlay == null) continue;

        final rect = Rect.fromLTWH(
          x * tileSize.toDouble() -
              camera.position.dx +
              alignment.dx,
          y * tileSize.toDouble() -
              camera.position.dy +
              alignment.dy,
          tileSize.toDouble(),
          tileSize.toDouble(),
        );

        overlay.sheet.draw(
          canvas,
          source: overlay.sprite,
          destination: rect,
        );
      }
    }
  }


  void _drawWorldObjects(Canvas canvas) {
    final alignment = camera.getMapAlignmentOffset(world.map);

    canvas.save();

    canvas.translate(
      -camera.position.dx + alignment.dx,
      -camera.position.dy + alignment.dy,
    );

    final objects =
        world.objects.renderableObjects.toList()
        ..add(player);

    objects.sort((a, b) {
      final objectA = a as GameObject;
      final objectB = b as GameObject;

      return objectA.depth.compareTo(objectB.depth);
    });

    for (final object in objects) {
      object.render(canvas, assets);
    }

    if (showCollisionDebug) {
      CollisionDebugRenderer.render(canvas, world);
    }

    canvas.restore();
  }



  @override
  bool shouldRepaint(covariant GamePainter oldDelegate) {
    return true;
        //oldDelegate.grassSheet != grassSheet ||
        //oldDelegate.dirtSheet != dirtSheet ||
        //oldDelegate.waterSheet != waterSheet;
  }
}