import '../rendering/sprite_sheet.dart';
import 'package:little_world/game/rendering/character/loaded_character.dart';


class GameAssets {
  final SpriteSheet groundSheet;

  final SpriteSheet vegetationSheet;
  final SpriteSheet houseSheet;
  //final SpriteSheet plantSheet;
  final SpriteSheet vegetalResourcesSheet;

  final LoadedCharacter playerBoy;
  final LoadedCharacter playerGirl;
  final LoadedCharacter reptus;

  final LoadedCharacter pietro;
  final LoadedCharacter bobDino;


  const GameAssets({
    required this.groundSheet,
    
    required this.vegetationSheet,
    required this.houseSheet,
    //required this.plantSheet,
    required this.vegetalResourcesSheet,

    required this.playerBoy,
    required this.playerGirl,
    required this.reptus,

    required this.pietro,
    required this.bobDino,
  });
}