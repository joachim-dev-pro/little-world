import '../rendering/sprite_sheet.dart';
import 'package:little_world/game/rendering/character/loaded_character.dart';


class GameAssets {
  final SpriteSheet grassSheet;
  final SpriteSheet dirtSheet;
  final SpriteSheet waterSheet;

  final SpriteSheet vegetationSheet;
  final SpriteSheet houseSheet;

  final LoadedCharacter playerBoy;
  final LoadedCharacter playerGirl;
  final LoadedCharacter reptus;

  final LoadedCharacter pietro;
  final LoadedCharacter triceratops;
  final LoadedCharacter bobDino;


  const GameAssets({
    required this.grassSheet,
    required this.dirtSheet,
    required this.waterSheet,
    
    required this.vegetationSheet,
    required this.houseSheet,

    required this.playerBoy,
    required this.playerGirl,
    required this.reptus,

    required this.pietro,
    required this.triceratops,
    required this.bobDino,
  });
}