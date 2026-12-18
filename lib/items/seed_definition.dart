import 'package:little_world/items/item_definition.dart';
import 'package:little_world/farming/cultivation_definition.dart';


class SeedDefinition extends ItemDefinition {
  final CultivationDefinition cultivation;

  const SeedDefinition({
    required super.id,
    required super.name,
    super.maxStack = 99,
    super.icon,
    required this.cultivation,
  });
}