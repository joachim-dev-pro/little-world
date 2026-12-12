import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:little_world/game/items/inventory.dart';


class InventoryDebugRenderer {
  static void render(
    Canvas canvas,
    Inventory inventory,
  ) {
    const padding = 6.0;
    const lineHeight = 12.0;

    final entries = inventory.slots
        .where((slot) => !slot.isEmpty)
        .toList();

    Paint backgroundPaint = Paint()
      ..color = Color(0xDD172C27);

    final textStyle = const TextStyle(
      color: Colors.white,
      fontSize: 8,
      fontFamily: 'monospace',
    );

    final lines = entries.isEmpty
        ? ['Inventaire vide']
        : entries.map(
            (entry) =>
                '${entry.item!.name} : ${entry.quantity}',
          ).toList();

    final width = 105.0;
    final height = padding * 2 + lines.length * lineHeight;

    canvas.drawRect(
      Rect.fromLTWH(5, 5, width, height),
      backgroundPaint,
    );

    for (var i = 0; i < lines.length; i++) {
      final textPainter = TextPainter(
        text: TextSpan(
          text: lines[i],
          style: textStyle,
        ),
        textDirection: TextDirection.ltr,
      )..layout();

      textPainter.paint(
        canvas,
        Offset(5 + padding, 5 + padding + i * lineHeight),
      );
    }
  }
}