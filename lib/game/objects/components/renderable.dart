import 'dart:ui';
import '../../../assets/game_assets.dart';


abstract interface class Renderable {
  void render(Canvas canvas, GameAssets assets);
}