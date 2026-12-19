import 'dart:ui' as ui;

import 'package:little_world/assets/sprites/sprite_sheet.dart';
import 'package:little_world/game/world/game_map.dart';
import 'package:little_world/game/world/terrain/ground_resolver.dart';


class GroundLayer {
  GroundLayer._(this.image);

  ui.Image image;

  /// Dessine toute la carte à l'échelle 1:1 dans une image.
  /// À appeler après la génération/normalisation de la carte.
  static GroundLayer bake(
    GameMap map,
    GroundResolver resolver,
    SpriteSheet sheet,
  ) {
    return GroundLayer._(_render(map, resolver, sheet));
  }

  /// À appeler si la carte change en cours de partie.
  void rebake(GameMap map, GroundResolver resolver, SpriteSheet sheet) {
    image.dispose();
    image = _render(map, resolver, sheet);
  }

  void dispose() => image.dispose();

  static ui.Image _render(
    GameMap map,
    GroundResolver resolver,
    SpriteSheet sheet,
  ) {
    final tile = GameMap.tileSize.toDouble();
    final recorder = ui.PictureRecorder();
    final canvas = ui.Canvas(recorder);

    final paint = ui.Paint()
      ..filterQuality = ui.FilterQuality.none
      ..isAntiAlias = false;

    for (var y = 0; y < map.height; y++) {
      for (var x = 0; x < map.width; x++) {
        canvas.drawImageRect(
          sheet.image,
          resolver.resolve(x, y),
          ui.Rect.fromLTWH(x * tile, y * tile, tile, tile),
          paint,
        );
      }
    }

    final picture = recorder.endRecording();
    final image = picture.toImageSync(
      (map.width * tile).toInt(),
      (map.height * tile).toInt(),
    );
    picture.dispose();
    return image;
  }
}