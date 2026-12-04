import 'dart:ui';
import '../../rendering/game_assets.dart';


abstract interface class Renderable {
  void render(Canvas canvas, GameAssets assets);
}