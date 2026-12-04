import 'dart:ui' as ui;
import 'package:flutter/services.dart';


class SpriteSheet {
  final ui.Image image;

  SpriteSheet(this.image);

  static Future<SpriteSheet> load(String assetPath) async {
    final data = await rootBundle.load(assetPath);

    final codec = await ui.instantiateImageCodec(
      data.buffer.asUint8List(),
    );

    final frame = await codec.getNextFrame();

    return SpriteSheet(frame.image);
  }
  

  void draw(
    ui.Canvas canvas, {
    required ui.Rect source,
    required ui.Rect destination,
  }) {
    final paint = ui.Paint()
      ..filterQuality = ui.FilterQuality.none
      ..isAntiAlias = false;

    canvas.drawImageRect(
      image,
      source,
      destination,
      paint,
    );
  }
}