import 'dart:ui' as ui;
import 'package:flutter/services.dart';


class SpriteSheet {
  final ui.Image image;

  SpriteSheet(this.image);

  static final ui.Paint _paint = ui.Paint()
    ..filterQuality = ui.FilterQuality.none
    ..isAntiAlias = false;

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
    final snapped = ui.Rect.fromLTWH(
      destination.left.roundToDouble(),
      destination.top.roundToDouble(),
      destination.width,
      destination.height,
    );

    canvas.drawImageRect(
      image,
      source.deflate(0.1),
      snapped,
      _paint,
    );
  }
}