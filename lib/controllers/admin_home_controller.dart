import 'package:get/get.dart';
import '../models/admin_alert.dart';
import '../models/admin_active_trip.dart';

class AdminHomeController extends GetxController {
  final userName = 'Admin User'.obs;
  final role = 'Admin'.obs;

  final isLoading = true.obs;
  final alerts = <AdminAlert>[].obs;
  final activeTrips = <AdminActiveTrip>[].obs;

  @override
  void onInit() {
    super.onInit();
    _load();
  }

  Future<void> _load() async {
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 420));
    alerts.assignAll(_mockAlerts());
    activeTrips.assignAll(_mockTrips());
    isLoading.value = false;
  }

  void refreshAll() => _load();

  void openTrip(AdminActiveTrip t) {
    Get.snackbar('Trip', '${t.title} (${t.busId})');
  }

  List<AdminAlert> _mockAlerts() {
    final now = DateTime.now();
    return [
      AdminAlert(
        id: 'a1',
        message: 'Bus-105 is running 10 mins behind schedule.',
        time: DateTime(now.year, now.month, now.day, 7, 18),
        severity: AlertSeverity.warning,
      ),
      AdminAlert(
        id: 'a2',
        message: 'Unscheduled rider attempted to board Bus-105.',
        time: DateTime(now.year, now.month, now.day, 7, 20),
        severity: AlertSeverity.danger,
      ),
    ];
  }

  List<AdminActiveTrip> _mockTrips() {
    return [
      AdminActiveTrip(
        id: 't1',
        title: 'North Secondary AM',
        busId: 'Bus-104',
        riders: 18,
        capacity: 30,
        status: TripPunctuality.onTime,
      ),
      AdminActiveTrip(
        id: 't2',
        title: 'South Primary AM',
        busId: 'Bus-105',
        riders: 10,
        capacity: 22,
        status: TripPunctuality.delayed,
      ),
      AdminActiveTrip(
        id: 't3',
        title: 'West Elementary AM',
        busId: 'Bus-103',
        riders: 0,
        capacity: 18,
        status: TripPunctuality.onTime,
      ),
    ];
  }
}
