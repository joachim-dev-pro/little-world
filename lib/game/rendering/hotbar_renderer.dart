import 'package:flutter/material.dart';
import 'package:little_world/game/assets/game_assets.dart';

import 'package:little_world/game/items/inventory_slot.dart';
import 'package:little_world/game/objects/characters/game_player.dart';
import 'package:little_world/game/rendering/game_painter.dart';


class HotbarRenderer {
  static const int slotSize = 18;
  static const int slotGap = 2;
  static const int hotbarSize = 10;

  static const double bottomPadding = 5;
  static const double outerPadding = 4;


  static void render(
    Canvas canvas,
    GamePlayer player,
    GameAssets assets,
  ) {
    final totalWidth =
        hotbarSize * slotSize +
        (hotbarSize - 1) * slotGap;

    final totalHeight =
        slotSize + outerPadding * 2;

    final startX =
        (GamePainter.virtualWidth - totalWidth) / 2;
    final startY =
        GamePainter.virtualHeight - totalHeight - bottomPadding;

    final backgroundRect = Rect.fromLTWH(
      startX - outerPadding,
      startY,
      totalWidth + outerPadding * 2,
      totalHeight,
    );

    // 1. Fond général
    canvas.drawRect(
      backgroundRect,
      Paint()..color = const Color(0xFF172C27),
    );

    // 2. Bordure générale
    canvas.drawRect(
      backgroundRect,
      Paint()
        ..color = const Color(0xFF82917A)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );

    // 3. Dessin des emplacements
    for (var i = 0; i < hotbarSize; i++) {
      final x = startX + i * (slotSize + slotGap);

      final rect = Rect.fromLTWH(
        x,
        startY + outerPadding,
        slotSize.toDouble(),
        slotSize.toDouble(),
      );

      final selected = i == player.selectedSlotIndex;

      // Fond du slot
      canvas.drawRect(
        rect,
        Paint()..color = const Color(0xFF293F35),
      );

      // Bordure induviduelle
      canvas.drawRect(
        rect,
        Paint()
          ..color = selected
              ? const Color(0xFFFFD75E)
              : const Color(0xFF607467)
          ..style = PaintingStyle.stroke
          ..strokeWidth = selected ? 2 : 1,
      );

      // Contenu
      final slot = player.inventory.slots[i];

      if (!slot.isEmpty) {
        _drawSlotContent(canvas, rect, slot, assets);
      }

      // Numéro du raccourci
      _drawNumber(canvas, rect, i);
    }
  }

  static void _drawSlotContent(
    Canvas canvas,
    Rect rect,
    InventorySlot slot,
    GameAssets assets,
  ) {

    final icon = slot.item!.icon;

    if (icon != null) {
      assets.vegetalResourcesSheet.draw(
        canvas,
        source: icon.sprite.source,
        destination: rect.deflate(2),
      );
    } else {
      _drawFallbackText(canvas, rect, slot.item!.name);
    }

    if (slot.quantity > 1) {
      final quantityPainter = TextPainter(
        text: TextSpan(
          text: '${slot.quantity}',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 5,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();

      quantityPainter.paint(
        canvas,
        Offset(
          rect.right - quantityPainter.width - 1,
          rect.bottom - quantityPainter.height,
        ),
      );
    }
  }


  static void _drawNumber(
    Canvas canvas,
    Rect rect,
    int index,
  ) {
    final number = index == 9 ? '0' : '${index + 1}';

    final painter = TextPainter(
      text: TextSpan(
        text: number,
        style: const TextStyle(
          color: Color(0xFFB7C5B8),
          fontSize: 5,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    painter.paint(
      canvas,
      Offset(rect.left + 1, rect.top + 1),
    );
  }


  static void _drawFallbackText(
    Canvas canvas,
    Rect rect,
    String name,
  ) {
    final painter = TextPainter(
      text: TextSpan(
        text: name[0].toUpperCase(),
        style: const TextStyle(
          color: Colors.white,
          fontSize: 8,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    painter.paint(
      canvas,
      rect.center - Offset(
        painter.width / 2,
        painter.height / 2,
      ),
    );
  }
}