enum ItemType { resource, icon, blueprint }

class ItemDefinition {
  final String id;
  final String name;
  final ItemType type;
  final String description;
  final String iconPath;
  final String rarity;

  const ItemDefinition({
    required this.id,
    required this.name,
    required this.type,
    required this.description,
    required this.iconPath,
    required this.rarity,
  });
}
