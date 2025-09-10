import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../controllers/admin_live_controller.dart';

class AdminLiveMapScreen extends StatelessWidget {
  AdminLiveMapScreen({super.key});

  final AdminLiveController c = Get.put(AdminLiveController());

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: cs.surfaceContainerHighest,
      appBar: AppBar(
        title: const Text('Live Map'),
        actions: [
          Obx(() => Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Center(
              child: Text(
                c.routeName.value,
                style: text.labelLarge?.copyWith(color: cs.onSurfaceVariant),
              ),
            ),
          )),
        ],
      ),
      body: Obx(() {
        if (c.isLoading.value) {
          return Center(child: CircularProgressIndicator(color: cs.primary));
        }
        return Column(
          children: [
            _AdminLiveMapCard(controller: c),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  _metric('Speed', '${c.speedKph.value.toStringAsFixed(1)} km/h', Icons.speed),
                  const SizedBox(width: 8),
                  _metric('Trip', c.activeTripId.value ?? 'N/A', Icons.route),
                ],
              ),
            ),
            const SizedBox(height: 10),
            // Quick toggles row
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  _chipToggle(
                    label: 'Route',
                    valueListenable: c.showRoute,
                    onChanged: (_) => c.toggleRoute(),
                  ),
                  const SizedBox(width: 8),
                  _chipToggle(
                    label: 'Stops',
                    valueListenable: c.showStops,
                    onChanged: (_) => c.toggleStops(),
                  ),
                  const SizedBox(width: 8),
                  _chipToggle(
                    label: 'Follow',
                    valueListenable: c.autoFollow,
                    onChanged: (_) => c.toggleFollow(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
          ],
        );
      }),
    );
  }

  Widget _metric(String label, String value, IconData icon) {
    final cs = Get.context!.theme.colorScheme;
    final text = Get.context!.theme.textTheme;
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: cs.surface,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)],
        ),
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(color: cs.primary.withOpacity(0.12), borderRadius: BorderRadius.circular(10)),
              child: Icon(icon, color: cs.primary, size: 18),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(value, style: text.titleMedium?.copyWith(fontWeight: FontWeight.w900, color: cs.onSurface)),
                const SizedBox(height: 2),
                Text(label, style: text.labelMedium?.copyWith(color: cs.onSurfaceVariant)),
              ]),
            ),
          ],
        ),
      ),
    );
  }

  Widget _chipToggle({
    required String label,
    required RxBool valueListenable,
    required ValueChanged<bool> onChanged,
  }) {
    final cs = Get.context!.theme.colorScheme;
    return Obx(() {
      final selected = valueListenable.value;
      return ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: onChanged,
        selectedColor: cs.primary.withOpacity(0.15),
        labelStyle: TextStyle(color: selected ? cs.primary : cs.onSurface),
      );
    });
  }
}

class _AdminLiveMapCard extends StatefulWidget {
  final AdminLiveController controller;
  const _AdminLiveMapCard({required this.controller});

  @override
  State<_AdminLiveMapCard> createState() => _AdminLiveMapCardState();
}

class _AdminLiveMapCardState extends State<_AdminLiveMapCard> {
  final MapController _map = MapController();
  bool _satellite = false;

  @override
  void initState() {
    super.initState();
    // initial follow once map is ready via post-frame
    WidgetsBinding.instance.addPostFrameCallback((_) => _moveToBus());
  }

  @override
  void didUpdateWidget(covariant _AdminLiveMapCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller.autoFollow.value) {
      _moveToBus();
    }
  }

  void _moveToBus() {
    final lat = widget.controller.busLat.value;
    final lng = widget.controller.busLng.value;
    try {
      _map.move(LatLng(lat, lng), _map.camera.zoom);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Obx(() {
      final bus = LatLng(widget.controller.busLat.value, widget.controller.busLng.value);
      final heading = widget.controller.headingDeg.value;
      final showRoute = widget.controller.showRoute.value;
      final showStops = widget.controller.showStops.value;
      final routePts = widget.controller.routePoints.toList();

      return Container(
        margin: const EdgeInsets.all(12),
        height: 340,
        decoration: BoxDecoration(
          color: cs.surface,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 10)],
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            FlutterMap(
              mapController: _map,
              options: MapOptions(
                initialCenter: bus,
                initialZoom: 15,
                onPositionChanged: (pos, _) {
                  // If user pans/zooms, disable follow
                  if (widget.controller.autoFollow.value) {
                    widget.controller.autoFollow.value = false;
                  }
                },
              ),
              children: [
                TileLayer(
                  urlTemplate: _satellite
                      ? 'https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}'
                      : 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.school.school',
                ),
                if (showRoute && routePts.isNotEmpty)
                  PolylineLayer(
                    polylines: [
                      Polyline(points: routePts, color: Colors.blueAccent.withOpacity(0.9), strokeWidth: 5),
                    ],
                  ),
                if (showStops && widget.controller.stops.isNotEmpty)
                  MarkerLayer(
                    markers: widget.controller.stops
                        .map((p) => Marker(
                      point: p,
                      width: 32,
                      height: 32,
                      child: const Icon(Icons.location_on, color: Colors.red, size: 28),
                    ))
                        .toList(),
                  ),
                MarkerLayer(markers: [
                  Marker(
                    point: bus,
                    width: 70,
                    height: 70,
                    child: Transform.rotate(
                      angle: heading * 3.141592653589793 / 180.0,
                      child: Image.asset(
                        'assets/images/bus.png',
                        width: 60,
                        height: 60,
                        filterQuality: FilterQuality.high,
                      ),
                    ),
                  ),
                ]),
              ],
            ),

            // Top-left controls
            Positioned(
              top: 10,
              left: 10,
              child: Column(
                children: [
                  _pill(
                    label: _satellite ? 'Satellite' : 'Default',
                    icon: _satellite ? Icons.satellite_alt : Icons.map,
                    onTap: () => setState(() => _satellite = !_satellite),
                  ),
                  const SizedBox(height: 8),
                  Obx(() => _pill(
                    label: widget.controller.autoFollow.value ? 'Following' : 'Free',
                    icon: Icons.my_location,
                    onTap: () {
                      widget.controller.toggleFollow();
                      if (widget.controller.autoFollow.value) _moveToBus();
                    },
                  )),
                ],
              ),
            ),

            // Loading route overlay
            if (widget.controller.isLoadingRoute.value)
              const Positioned.fill(child: IgnorePointer(child: Center(child: CircularProgressIndicator()))),
          ],
        ),
      );
    });
  }

  Widget _pill({required String label, required IconData icon, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.black87,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 6)],
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 16),
            const SizedBox(width: 6),
            Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
          ],
        ),
      ),
    );
  }
}
