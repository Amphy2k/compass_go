import 'package:hive/hive.dart';

part 'inventory.g.dart';

@HiveType(typeId: 0)
class Inventory {
  @HiveField(0)
  Map<String, int> items;

  Inventory({required this.items});
}
