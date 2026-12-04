class PlayerAnimation {
  final int frameCount;
  final int frameDurationMs;

  const PlayerAnimation({
    required this.frameCount,
    required this.frameDurationMs,
  });

  int getFrame(Duration elapsed) {
    return (elapsed.inMilliseconds ~/ frameDurationMs) % frameCount;
  }
}