import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:little_world/assets/game_assets.dart';
import 'package:little_world/items/inventory/inventory.dart';
import 'package:little_world/items/inventory/inventory_slot.dart';


class InventoryWidget extends StatefulWidget {
  final Inventory inventory;
  final GameAssets assets;

  final int initialSelectedIndex;
  final ValueChanged<int> onSelectionChanged;

  const InventoryWidget({
    super.key,
    required this.inventory,
    required this.assets,
    this.initialSelectedIndex = 0,
    required this.onSelectionChanged,
  });

  @override
  State<InventoryWidget> createState() => InventoryWidgetState();
}


class InventoryWidgetState extends State<InventoryWidget> {
  int _columnCount = 1;
  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialSelectedIndex;
  }

  void moveSelection(int offset) {
    final isVertical = offset.abs() > 1;

    final delta = isVertical
        ? offset.sign.toInt() * _columnCount
        : offset;

    final nextIndex = _selectedIndex + delta;

    if (nextIndex < 0 ||
        nextIndex >= widget.inventory.capacity) 
      {return;}

    // Empecher de changer de ligne avec droite/gauche
    if (!isVertical &&
        nextIndex ~/ _columnCount != _selectedIndex ~/ _columnCount)
      {return;}

    setState(() {
      _selectedIndex = nextIndex;
    });

    widget.onSelectionChanged(nextIndex);
  }

  @override
  Widget build(BuildContext context) {
    final slots = widget.inventory.slots;
    final selectedSlot = slots[_selectedIndex];


    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: const Color(0xFF293F35),
        border: Border.all(
          color: const Color(0xFF82917A),
          width: 2,
        ),
      ),

      child: LayoutBuilder(
        builder: (context, constraints) {
          const spacing = 5.0;
          const maxSlotSize = 42.0;
          const infoHeight = 28.0;
          const infoSpacing = 6.0;

          final availableGridHeight =
              constraints.maxHeight - infoHeight - infoSpacing;

          final columns = math.min(
            slots.length,
            ((constraints.maxWidth + spacing) / (maxSlotSize + spacing))
                .ceil()
                .clamp(1, slots.length),
          );

          final rows = (slots.length / columns).ceil();

          final widthSize =
              (constraints.maxWidth - spacing * (columns - 1)) / columns;

          final heightSize =
              (availableGridHeight - spacing * (rows - 1)) / rows;

          final slotSize = math.min(widthSize, heightSize);

          _columnCount = columns;

          final gridWidth =
              columns * slotSize + (columns - 1) * spacing;

          final gridHeight =
              rows * slotSize + (rows - 1) * spacing;

          return Column(
            children: [
              Expanded(
                child: Center(
                  child: SizedBox(
                    width: gridWidth,
                    height: gridHeight,
                    child: GridView.builder(
                      padding: EdgeInsets.zero,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: slots.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: columns,
                        crossAxisSpacing: spacing,
                        mainAxisSpacing: spacing,
                        childAspectRatio: 1,
                      ),
                      itemBuilder: (context, index) {
                        return _InventorySlotWidget(
                          slot: slots[index],
                          assets: widget.assets,
                          selected: index == _selectedIndex,
                        );
                      },
                    ),
                  ),
                ),
              ),

              const SizedBox(height: infoSpacing),

              SizedBox(
                height: infoHeight,
                child: _InventoryItemInfo(slot: selectedSlot),
              ),
            ],
          );
        },
      ),
    );
  }
}


class _InventorySlotWidget extends StatelessWidget {
  final InventorySlot slot;
  final GameAssets assets;
  final bool selected;

  const _InventorySlotWidget({
    required this.slot,
    required this.assets,
    required this.selected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF172C27),
        border: Border.all(
          color: selected
              ? const Color(0xFFFFD75E)
              : const Color(0xFF607467),
          width: selected ? 2 : 1,
        ),
      ),
      child: Stack(
        children: [
          if (!slot.isEmpty)
            Positioned.fill(
              child: _buildIcon(),
            ),

          if (slot.quantity > 1)
            Positioned(
              right: 3,
              bottom: 1,
              child: Text(
                '${slot.quantity}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  shadows: [
                    Shadow(
                      color: Colors.black,
                      offset: Offset(1, 1),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildIcon() {
    final icon = slot.item!.icon;

    if (icon == null) {
      return Center(
        child: Text(
          slot.item!.name,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 8,
          ),
        ),
      );
    }

    return CustomPaint(
      painter: _InventoryItemPainter(
        assets: assets,
        slot: slot,
      ),
    );
  }
}


class _InventoryItemPainter extends CustomPainter {
  final GameAssets assets;
  final InventorySlot slot;

  const _InventoryItemPainter({
    required this.assets,
    required this.slot,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final icon = slot.item?.icon;
    if (icon == null) return;

    assets.vegetalResourcesSheet.draw(
      canvas,
      source: icon.sprite.source,
      destination: Rect.fromLTWH(
        3,
        3,
        size.width - 6,
        size.height - 6,
      ),
    );
  }

  @override
  bool shouldRepaint(covariant _InventoryItemPainter oldDelegate) {
    return oldDelegate.slot != slot ||
        oldDelegate.assets != assets;
  }
}


class _InventoryItemInfo extends StatelessWidget {
  final InventorySlot slot;

  const _InventoryItemInfo({
    required this.slot,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 28,
      child: Row(
        children: [
          Expanded(
            child: Text(
              slot.isEmpty ? 'Emplacement vide' : slot.item!.name,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),

          if (!slot.isEmpty)
            Text(
              'x${slot.quantity}',
              style: const TextStyle(
                color: Color(0xFFFFD75E),
                fontSize: 11,
              ),
            ),
        ],
      ),
    );
  }
}