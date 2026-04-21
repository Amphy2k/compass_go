import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import 'package:compass_go_project/app_state.dart';
import 'package:compass_go_project/widgets/map_display.dart';

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  final MapController _mapController = MapController();

  @override
  void initState() {
    super.initState();

    final appState = Provider.of<AppState>(context, listen: false);
    appState.init();
  }

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);

    if (!appState.isInitialized) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Consumer<AppState>(
      builder: (context, appState, child) {
        final currentLatLng = LatLng(appState.latitude, appState.longitude);

        // Move map AFTER build completes
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _mapController.move(currentLatLng, 16);
        });

        return Scaffold(
          body: Stack(
            children: [
              // 1. FlutterMap as the background
              MapDisplay(appState: appState, mapController: _mapController),

              // Player Icon
              Center(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.indigo,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: const Icon(
                    Icons.person,
                    size: 50,
                    color: Colors.white,
                  ),
                ),
              ),

              // Profile Button
              Positioned(
                top: 40,
                left: 20,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.indigo,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: IconButton(
                    icon: const Icon(
                      Icons.person,
                      size: 50,
                      color: Colors.white,
                    ),
                    onPressed: () {
                      Navigator.pushNamed(context, '/profile');
                    },
                  ),
                ),
              ),

              // Collection Button
              Positioned(
                bottom: 60,
                left: 20,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.indigo,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: IconButton(
                    icon: const Icon(
                      Icons.collections,
                      size: 50,
                      color: Colors.white,
                    ),
                    onPressed: () {
                      Navigator.pushNamed(context, '/collection');
                    },
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
