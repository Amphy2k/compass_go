import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:flutter/services.dart';
import 'package:hive/hive.dart';
import 'dart:convert';
import 'dart:math';
import 'dart:async';

import 'models/waypoint.dart';
import 'models/recipes.dart';
import 'models/inventory.dart';
import 'models/item_definitions.dart';
import 'models/active_print_job.dart';
import 'models/rarity_config_data.dart';

class AppState extends ChangeNotifier {
  double latitude = 0.0;
  double longitude = 0.0;
  bool isInitialized = false;

  List<Waypoint> waypoints = [];
  List<Recipe> recipes = [];
  Map<int, DateTime> vaultCooldowns = {};
  Map<String, ItemDefinition> items = {};
  Map<String, RarityConfigData> rarityConfig = {};
  late Box<Inventory> inventoryBox;
  late Inventory inventory;
  ActivePrintJob? activePrintJob;
  Timer? _printTimer;

  // Initialize
  Future<void> init() async {
    await initInventory(); // 💾 MUST be first
    await loadItems();
    await loadWaypoints(); // 🗺️ safe after
    startTracking(); // 📍 doesn't need await

    isInitialized = true;
    notifyListeners();
  }

  //    Tracking State
  // Asks on startup for tracking permissions.
  // Updates the players position when moving.
  void startTracking() async {
    // Request permission
    LocationPermission permission = await Geolocator.requestPermission();

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      return;
    }

    Position? lastPosition;

    // Start listening to position stream
    Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 1, // update every ~1 meter
      ),
    ).listen((Position position) {
      if (lastPosition != null &&
          Geolocator.distanceBetween(
                lastPosition!.latitude,
                lastPosition!.longitude,
                position.latitude,
                position.longitude,
              ) <
              2) {
        return;
      }

      lastPosition = position;

      latitude = position.latitude;
      longitude = position.longitude;

      notifyListeners();
    });
  }

  //    Waypoints State
  // Loads the saved waypoints from the json file.
  Future<void> loadWaypoints() async {
    final String jsonString = await rootBundle.loadString(
      'assets/data/waypoints.json',
    );

    final List<dynamic> jsonData = json.decode(jsonString);

    waypoints = jsonData.map((e) => Waypoint.fromJson(e)).toList();

    notifyListeners();
  }

  //    Vault States
  // Checks if a specific vault is on cooldown.
  // Starts a cooldown for a specific vault for 5 minutes.
  bool isVaultOnCooldown(int vaultId) {
    if (!vaultCooldowns.containsKey(vaultId)) return false;

    final expiry = vaultCooldowns[vaultId]!;
    return DateTime.now().isBefore(expiry);
  }

  void startVaultCooldown(int vaultId) {
    vaultCooldowns[vaultId] = DateTime.now().add(const Duration(minutes: 5));

    notifyListeners();
  }

  //    Inventory States
  // The initialize inventory ststem that should run on start either creating the empty inventory or pulling the saved inventory from the users on-device saved data. Note that in a real deployment this would be server-side to prevent use data loss.
  // The save inventory which updates the players inventory with any new items.
  Future<void> initInventory() async {
    inventoryBox = await Hive.openBox<Inventory>('inventoryBox');

    if (!inventoryBox.containsKey('playerInventory')) {
      inventory = Inventory(items: {});
      await inventoryBox.put('playerInventory', inventory);
    } else {
      inventory = inventoryBox.get('playerInventory')!;
    }

    notifyListeners();
  }

  Future<void> saveInventory() async {
    await inventoryBox.put('playerInventory', inventory);
  }

  //    Inventory Control
  // Adds the item to the inventory.
  // Removes the item from the inventory.
  void addItem(String id, int amount) {
    inventory.items[id] = (inventory.items[id] ?? 0) + amount;

    saveInventory();
    notifyListeners();
  }

  void removeItem(String id, int amount) {
    final current = inventory.items[id] ?? 0;
    final updated = current - amount;

    if (updated <= 0) {
      inventory.items.remove(id);
    } else {
      inventory.items[id] = updated;
    }

    saveInventory();
    notifyListeners();
  }

  //    Items Control
  // Loads the items and recipies from the assets.
  Future<void> loadItems() async {
    final String jsonString = await rootBundle.loadString(
      'assets/data/items.json',
    );

    final data = json.decode(jsonString);

    // Load rarity config
    rarityConfig = {
      for (var key in data['rarityConfig'].keys)
        key: RarityConfigData.fromJson(
          Map<String, dynamic>.from(data['rarityConfig'][key]),
        ),
    };

    // Load items
    items = {
      for (var item in data['items'])
        item['id']: ItemDefinition(
          id: item['id'],
          name: item['name'],
          type: ItemType.values.firstWhere(
            (e) => e.toString().split('.').last == item['type'],
          ),
          iconPath: item['icon'],
          description: item['description'],
          rarity: item['rarity'],
        ),
    };

    // Load recipes
    recipes = (data['recipes'] as List)
        .map(
          (r) => Recipe(
            outputId: r['output'],
            blueprintId: r['blueprint'],
            materials: Map<String, int>.from(r['materials']),
          ),
        )
        .toList();
  }

  //    Helper Methods
  // Gets the definiton of an item.
  // Gets the recipe for an item.
  // Gets the amount owned for the item.
  // Gets the print time for a rarity.
  // Gets the research cost for the rarity.
  // Gets the rarity of an item.
  // Checks if the user has enough of an item.
  ItemDefinition getItem(String id) {
    final item = items[id];

    if (item == null) {
      throw Exception("Item not found: $id");
    }

    return item;
  }

  Recipe? getRecipeByBlueprint(String blueprintId) {
    try {
      return recipes.firstWhere((r) => r.blueprintId == blueprintId);
    } catch (e) {
      return null;
    }
  }

  int getItemCount(String id) {
    return inventory.items[id] ?? 0;
  }

  int getPrintTime(String blueprintId) {
    final blueprint = getItem(blueprintId);
    final minutes = rarityConfig[blueprint.rarity]!.printTime;

    return minutes;
  }

  int getResearchCost(String blueprintId) {
    final blueprint = getItem(blueprintId);
    return rarityConfig[blueprint.rarity]!.researchCost;
  }

  RarityConfigData getRarity(String rarity) {
    final config = rarityConfig[rarity];

    if (config == null) {
      throw Exception("Missing rarity config: $rarity");
    }

    return config;
  }

  bool hasEnoughOf(String itemId, int requiredAmount) {
    return (inventory.items[itemId] ?? 0) >= requiredAmount;
  }

  //    Printing Methods
  // Checks if the player has all the required resurces for a print.
  // Starts the printing process for a blueprint.
  // Ends the printing process.
  // Gets the remaining print time for an icon.
  // Updates the update time when printing is happening.
  bool hasMaterials(String blueprintId) {
    final recipe = getRecipeByBlueprint(blueprintId);

    if (recipe == null) return false;

    // check materials
    for (var entry in recipe.materials.entries) {
      if ((inventory.items[entry.key] ?? 0) < entry.value) {
        return false;
      }
    }

    // check research
    final researchCost = getResearchCost(blueprintId);
    if ((inventory.items["research"] ?? 0) < researchCost) {
      return false;
    }

    return true;
  }

  void startPrint(String blueprintId) {
    if (!hasMaterials(blueprintId)) return;

    final recipe = getRecipeByBlueprint(blueprintId);
    if (recipe == null) return;

    // remove materials
    for (var entry in recipe.materials.entries) {
      removeItem(entry.key, entry.value);
    }

    // remove research
    removeItem("research", getResearchCost(blueprintId));

    // remove blueprint
    removeItem(blueprintId, 1);

    final duration = getPrintTime(blueprintId);

    activePrintJob = ActivePrintJob(
      itemId: recipe.outputId,
      startTime: DateTime.now(),
      durationSeconds: duration,
    );

    startPrintTicker();

    saveInventory();
    notifyListeners();
  }

  void finishPrint() {
    if (activePrintJob == null) return;

    final job = activePrintJob!;
    addItem(job.itemId, 1);

    activePrintJob = null;

    _printTimer?.cancel();
    _printTimer = null;

    saveInventory();
    notifyListeners();
  }

  Duration get remainingPrintTime {
    final job = activePrintJob;
    if (job == null) return Duration.zero;

    final end = job.startTime.add(Duration(seconds: job.durationSeconds));
    final remaining = end.difference(DateTime.now());

    return remaining.isNegative ? Duration.zero : remaining;
  }

  // Starts print timer.
  void startPrintTicker() {
    _printTimer?.cancel();

    _printTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (activePrintJob == null) return;

      notifyListeners();

      // optional auto-complete check
      if (remainingPrintTime == Duration.zero) {
        activePrintJob!.isCompleted = true;
        notifyListeners();
      }
    });
  }

  //    Vault Method
  // The code that sets up and determines how opening a vault and granting rewards works.
  List<Map<String, dynamic>> openVaultRewards(String rarity, int vaultId) {
    final random = Random();

    final config = rarityConfig[rarity];

    if (config == null) {
      throw Exception("Missing rarity config for: $rarity");
    }

    final blueprintChance = config.blueprintChance;
    final resourceCount = config.resourceCount;
    final researchAmount = (config.researchCost / 10).toInt();
    // **^^^ MODIFY THIS LINE TO CHANGE THE RESEARCH AMOUNT ^^^**

    final rewardList = <Map<String, dynamic>>[];

    final allItems = items.values.toList();

    final resources = allItems
        .where((i) => i.type.name == "resource" && i.id != "research")
        .toList();

    final blueprints = allItems
        .where((i) => i.type.name == "blueprint")
        .toList();

    // 🟢 resources
    for (int i = 0; i < resourceCount; i++) {
      final item = resources[random.nextInt(resources.length)];
      rewardList.add({"id": item.id, "amount": 1});
    }

    // 📘 blueprint
    if (random.nextDouble() < blueprintChance && blueprints.isNotEmpty) {
      final bp = blueprints[random.nextInt(blueprints.length)];
      rewardList.add({"id": bp.id, "amount": 1});
    }

    // 🧪 research (always drops)
    rewardList.add({"id": "research", "amount": researchAmount});

    // 🔁 merge duplicates
    final Map<String, int> merged = {};

    for (final r in rewardList) {
      final id = r["id"] as String;
      final amount = (r["amount"] as num).toInt();

      merged[id] = (merged[id] ?? 0) + amount;
    }

    // 💾 apply to inventory
    merged.forEach((id, amount) {
      addItem(id, amount);
    });

    startVaultCooldown(vaultId);

    // 🎁 return UI data ONLY
    return merged.entries.map((e) => {"id": e.key, "amount": e.value}).toList();
  }
}
