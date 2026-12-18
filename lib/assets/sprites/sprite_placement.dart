import 'dart:ui';


class SpritePlacement {
  final Offset offset;
  final Size size;

  const SpritePlacement({
    this.offset = Offset.zero,
    required this.size,
  });

  Rect getRect(Offset worldPosition) {
    return Rect.fromLTWH(
      worldPosition.dx + offset.dx,
      worldPosition.dy + offset.dy,
      size.width,
      size.height,
    );
  }
}