import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';

import '../controllers/maps_controller.dart';
import '../controllers/trip_controller.dart';
import '../widgets/bus_map_widget.dart';
import '../widgets/scan_student_dialog.dart';
import '../widgets/stop_list_widget.dart';
import '../widgets/trip_in_progress_sheet.dart';

class MapsScreen extends StatefulWidget {
  const MapsScreen({super.key});

  @override
  State<MapsScreen> createState() => _MapsScreenState();
}

class _MapsScreenState extends State<MapsScreen> {
  final MapsController controller = Get.put(MapsController());
  final MapController mapController = MapController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: _buildAppBar(),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          Obx(() {
            return BusMapWidget(
              mapController: mapController,
              stops: controller.stops,
              currentLocation: controller.currentLocation.value,
              routePoints: controller.routePoints,
              isLoadingRoute: controller.isLoadingRoute.value,
              headingDeg: controller.headingDeg.value,
            );
          }),
          _TopPills(),
          Align(
            alignment: Alignment.bottomCenter,
            child: _BottomGlassPanel(controller: controller),
          ),
        ],
      ),
    );
  }
}

class _TopPills extends StatelessWidget {
  _TopPills({super.key});

  final MapsController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Obx(() {
              if (!controller.isTripActive.value) {
                return const SizedBox.shrink();
              }
              return _glassPill(
                child: Row(
                  children: const [
                    Icon(Icons.directions_bus, size: 18, color: Colors.white),
                    SizedBox(width: 8),
                    Text(
                      'Trip in Progress',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                color: Colors.green.withOpacity(0.65),
              );
            }),
            const SizedBox(width: 8),
            Obx(() {
              final LatLng loc = controller.currentLocation.value;
              return _glassPill(
                child: Text(
                  'Lat ${loc.latitude.toStringAsFixed(4)} | Lng ${loc.longitude.toStringAsFixed(4)}',
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                ),
                color: Colors.black54,
              );
            }),
            Spacer(),
            IconButton(
              onPressed: controller.loadMockData,
              icon: const Icon(Icons.refresh, color: Colors.white),
              tooltip: 'Reload',
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.all<Color>(Colors.black),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _glassPill({required Widget child, required Color color}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 2)),
        ],
      ),
      child: child,
    );
  }
}

class _BottomGlassPanel extends StatelessWidget {
  final MapsController controller;

  const _BottomGlassPanel({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 12,
            spreadRadius: 1,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Icon(Icons.route, color: Colors.blue),
              SizedBox(width: 8),
              Text(
                'Route & Stops',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
              ),
              Spacer(),
              Obx(
                () => IconButton(
                  icon: Icon(
                    controller.expandValue.value == false
                        ? Icons.keyboard_arrow_down_rounded
                        : Icons.keyboard_arrow_up_rounded,
                    color: Colors.blue,
                  ),
                  onPressed: () {
                    controller.expandCollapse();
                  },
                ),
              ),
            ],
          ),
          Obx(
            () => !controller.expandValue.value
                ? Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(height: 12),
                      SizedBox(
                        height: 110,
                        child: StopListWidget(
                          stops: controller.stops,
                          onStopSelected: controller.onStopSelected,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Obx(
                        () => _ActionRow(
                          isTripActive: controller.isTripActive.value,
                          onStart: controller.startTrip,
                          onPause: controller.pauseTrip,
                          onResume: controller.resumeTrip,
                          onStop: controller.endTrip,
                        ),
                      ),
                    ],
                  )
                : SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}

class _ActionRow extends StatelessWidget {
  final bool isTripActive;
  final VoidCallback onStart;
  final VoidCallback onPause;
  final VoidCallback onResume;
  final VoidCallback onStop;

  const _ActionRow({
    super.key,
    required this.isTripActive,
    required this.onStart,
    required this.onPause,
    required this.onResume,
    required this.onStop,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            if (!isTripActive)
              _roundedButton(
                color: Colors.green,
                icon: Icons.play_arrow,
                label: 'Start',
                onTap: onStart,
              ),
            if (isTripActive) ...[
              _roundedButton(
                color: Colors.orange,
                icon: Icons.pause,
                label: 'Pause',
                onTap: onPause,
              ),
              const SizedBox(width: 8),
              _roundedButton(
                color: Colors.blue,
                icon: Icons.play_circle_fill,
                label: 'Resume',
                onTap: onResume,
              ),
              const SizedBox(width: 8),
              _roundedButton(
                color: Colors.red,
                icon: Icons.stop,
                label: 'Stop',
                onTap: onStop,
              ),
            ],
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            _roundedButton(
              color: Colors.black87,
              icon: Icons.layers,
              label: 'Scan Student',
              onTap: () => Get.dialog(
                ScanStudentDialog(eta: '07:12 AM (in 4 mins)'),
                barrierDismissible: false,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _roundedButton({
    required Color color,
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(30),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(30),
            boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 6)],
          ),
          child: Row(
            children: [
              Icon(icon, color: Colors.white),
              const SizedBox(width: 6),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
