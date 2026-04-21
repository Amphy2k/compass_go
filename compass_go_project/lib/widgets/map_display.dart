import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import 'package:compass_go_project/app_state.dart';
import 'package:compass_go_project/secrets.dart';
import 'package:compass_go_project/utils/vault_colour.dart';

class MapDisplay extends StatelessWidget {
  final AppState appState;
  final MapController mapController;

  const MapDisplay({
    super.key,
    required this.appState,
    required this.mapController,
  });

  @override
  Widget build(BuildContext context) {
    final currentLatLng = LatLng(appState.latitude, appState.longitude);

    return FlutterMap(
      mapController: mapController,
      options: MapOptions(
        initialCenter: currentLatLng,
        initialZoom: 14,

        // 🚫 Disable all user interactions
        interactionOptions: const InteractionOptions(
          flags: InteractiveFlag.none,
        ),
      ),
      children: [
        TileLayer(
          urlTemplate:
              'https://api.maptiler.com/maps/streets/{z}/{x}/{y}.png?key=$MAPTILER_API_KEY',
        ),

        MarkerLayer(
          markers: appState.waypoints.map((wp) {
            final isOnCooldown = appState.isVaultOnCooldown(wp.id);

            return Marker(
              point: LatLng(wp.latitude, wp.longitude),
              width: 40,
              height: 40,
              child: GestureDetector(
                onTap: isOnCooldown
                    ? null
                    : () {
                        Navigator.pushNamed(
                          context,
                          '/structures/vault',
                          arguments: wp,
                        );
                      },
                child: Icon(
                  isOnCooldown ? Icons.lock_open : Icons.lock,
                  color: isOnCooldown ? Colors.grey : getVaultColor(wp.type),
                  size: 35,
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
