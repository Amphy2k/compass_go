import 'package:compass_go_project/pages/profile/stats.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'app_state.dart';
import 'pages/map.dart';
import 'pages/structures/vault.dart';
import 'pages/profile/home.dart';
import 'pages/collection/collection.dart';
import 'pages/collection/item_detail.dart';
import 'pages/collection/printing_detail.dart';
import 'models/inventory.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  Hive.registerAdapter(InventoryAdapter());

  runApp(const CompassGoApp());
}

class CompassGoApp extends StatelessWidget {
  const CompassGoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AppState(),
      child: MaterialApp(
        initialRoute: '/map',

        routes: {
          '/map': (context) => MapPage(),
          '/structures/vault': (context) => const VaultPage(),
          '/profile': (context) => const ProfileHomePage(),
          '/profile/stats': (context) => const ProfileStatsPage(),
          '/collection': (context) => const Collection(),
          '/collection/details': (context) => const ItemDetailPage(),
          '/collection/printing': (context) => const PrintingDetailPage(),
        },
      ),
    );
  }
}
