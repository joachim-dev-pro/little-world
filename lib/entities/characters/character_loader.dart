import '../../assets/sprites/sprite_sheet.dart';
import 'character_definition.dart';
import 'character_animation_type.dart';
import 'loaded_character.dart';


class CharacterLoader {
  static Future<LoadedCharacter> load(
    CharacterDefinition definition,
  ) async {
    final entries = definition.animations.entries.toList();

    final sheets = await Future.wait(
      entries.map(
        (entry) => SpriteSheet.load(entry.value.assetPath),
      ),
    );

    final animations = <CharacterAnimationType, LoadedCharacterAnimation>{};

    for (int i = 0; i < entries.length; i++) {
      final entry = entries[i];

      animations[entry.key] = LoadedCharacterAnimation(
        data: entry.value,
        sheet: sheets[i],
      );
    }

    return LoadedCharacter(
      definition: definition,
      animations: animations,
    );
  }
}