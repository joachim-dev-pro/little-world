class ItemDefinition {
  final String id;
  final String name;
  final int maxStack;

  const ItemDefinition({
    required this.id,
    required this.name,
    this.maxStack = 99,
  }) : assert(maxStack > 0);
}