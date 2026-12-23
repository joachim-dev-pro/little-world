import 'sprites/sprite_sheet.dart';
import 'package:little_world/entities/characters/loaded_character.dart';


class GameAssets {
  final SpriteSheet groundSheet;

  final SpriteSheet vegetationSheet;
  final SpriteSheet houseSheet;
  //final SpriteSheet plantSheet;
  final SpriteSheet vegetalResourcesSheet;

  final LoadedCharacter playerBoy;
  final LoadedCharacter playerGirl;
  final LoadedCharacter reptus;
  final LoadedCharacter boreas;
  final LoadedCharacter jimmy;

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
    required this.boreas,
    required this.jimmy,

    required this.pietro,
    required this.bobDino,
  });
}