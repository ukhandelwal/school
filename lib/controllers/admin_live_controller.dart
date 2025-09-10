import 'dart:async';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';
import 'dart:math' as math;

import '../services/location_service.dart'; // optional, for admin-side location if needed
import '../services/routing_service.dart'; // OSRM-based from your app
import '../services/websocket_service.dart'; // to subscribe to bus updates

class AdminLiveController extends GetxController {
  // Inputs
  final String? initialTripId;

  AdminLiveController({this.initialTripId});

  // State
  final isLoading = true.obs;
  final isConnected = false.obs;

  // Trip meta
  final activeTripId = RxnString();
  final routeName = '—'.obs;
  final busId = RxnString();

  // Live telemetry
  final busLat = 26.9124.obs; // Jaipur center fallback
  final busLng = 75.7873.obs;
  final headingDeg = 0.0.obs;
  final speedKph = 0.0.obs;
  final lastUpdateAt = Rxn<DateTime>();

  // Map visuals
  final routePoints = <LatLng>[].obs;
  final stops = <LatLng>[].obs;
  final isLoadingRoute = false.obs;

  // Filters
  final showRoute = true.obs;
  final showStops = true.obs;
  final autoFollow = true.obs;

  // Timers/streams
  Timer? _mockTimer;
  StreamSubscription? _wsSub;

  // Services
  final _ws = WebSocketService();

  @override
  void onInit() {
    super.onInit();
    activeTripId.value = initialTripId ?? (Get.arguments as String?);
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    isLoading.value = true;
    try {
      // 1) Load trip metadata (replace with API)
      await _loadTripMeta();

      // 2) Load route (stops -> OSRM polyline)
      await _buildRoutePolyline();

      // 3) Connect to live stream
      await _connectWebSocket();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _loadTripMeta() async {
    // TODO: Replace with API call; mocked data for now
    final tripId = activeTripId.value ?? 't1';
    routeName.value = switch (tripId) {
      't1' => 'North Secondary AM',
      't2' => 'South Primary AM',
      't3' => 'West Elementary AM',
      _ => 'Live Trip',
    };
    busId.value = switch (tripId) {
      't1' => 'Bus-104',
      't2' => 'Bus-105',
      't3' => 'Bus-103',
      _ => 'Bus-101',
    };

    // Mock a few stops near Jaipur
    stops.assignAll([
      const LatLng(26.9124, 75.7873),
      const LatLng(26.9180, 75.8000),
      const LatLng(26.9230, 75.8150),
    ]);
  }

  Future<void> _buildRoutePolyline() async {
    if (stops.length < 2) {
      routePoints.clear();
      return;
    }
    isLoadingRoute.value = true;
    try {
      final pts = await RoutingService.getRouteCoordinates(stops.toList());
      if (pts.isNotEmpty) {
        routePoints.assignAll(pts);
      } else {
        routePoints.assignAll(stops); // fallback: straight segments
      }
    } catch (_) {
      routePoints.assignAll(stops);
    } finally {
      isLoadingRoute.value = false;
    }
  }

  Future<void> _connectWebSocket() async {
    // Replace with your backend WS endpoint; falls back to mock if it fails
    try {
      _ws.connect('wss://example.com/bus-stream');
      isConnected.value = _ws.isConnected;
      _wsSub = _ws.stream.listen(
        (event) {
          // Expecting JSON: {lat,lng,speed,heading,timestamp,busId,tripId}
          // Parse and update; here we skip parsing for brevity
        },
        onError: (_) {
          isConnected.value = false;
          _startMockUpdates();
        },
        onDone: () {
          isConnected.value = false;
          _startMockUpdates();
        },
      );
    } catch (_) {
      isConnected.value = false;
      _startMockUpdates();
    }
  }

  void _startMockUpdates() {
    _mockTimer?.cancel();
    // Simulate movement along polyline or stops
    final path = routePoints.isNotEmpty ? routePoints : stops;
    if (path.isEmpty) return;

    int i = 0;
    _mockTimer = Timer.periodic(const Duration(seconds: 2), (_) {
      final p = path[i % path.length];
      final next = path[(i + 1) % path.length];
      final bearing = _bearing(p, next);

      busLat.value = p.latitude;
      busLng.value = p.longitude;
      headingDeg.value = bearing;
      speedKph.value = 32 + (i % 5) * 2.5;
      lastUpdateAt.value = DateTime.now();

      i++;
    });
  }

  // Simple bearing between two LatLngs in degrees
  double _bearing(LatLng a, LatLng b) {
    final dy = b.latitude - a.latitude;
    final dx = b.longitude - a.longitude;
    // atan2 takes (y, x) and returns radians in range -pi..pi
    final radians = math.atan2(dy, dx);
    final deg = radians * 180.0 / math.pi;
    return (deg + 360) % 360; // normalize to 0..360
  }

  double atan2Deg(double y, double x) {
    return math.atan2(y, x) * 180.0 / math.pi;
  }

  // Commands for UI
  void toggleRoute() => showRoute.toggle();

  void toggleStops() => showStops.toggle();

  void toggleFollow() => autoFollow.toggle();

  Future<void> recalcRoute() async => _buildRoutePolyline();

  @override
  void onClose() {
    _mockTimer?.cancel();
    _wsSub?.cancel();
    try {
      if (_ws.isConnected) _ws.disconnect();
    } catch (_) {}
    super.onClose();
  }
}
