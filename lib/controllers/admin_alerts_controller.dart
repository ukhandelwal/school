import 'package:get/get.dart';
import '../models/admin_alert.dart';

class AdminAlertsController extends GetxController {
  final isLoading = true.obs;
  final alerts = <AdminAlert>[].obs;
  final filter = 'All'.obs; // All, Warning, Danger

  @override
  void onInit() {
    super.onInit();
    _load();
  }

  Future<void> _load() async {
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 300));
    alerts.assignAll([
      AdminAlert(id:'1', message:'Route change approved for Bus-103.', time: DateTime.now().subtract(const Duration(minutes: 2)), severity: AlertSeverity.info),
      AdminAlert(id:'2', message:'Bus-105 is running 10 mins behind schedule.', time: DateTime.now().subtract(const Duration(minutes: 10)), severity: AlertSeverity.warning),
      AdminAlert(id:'3', message:'Unscheduled rider attempted to board Bus-105.', time: DateTime.now().subtract(const Duration(minutes: 12)), severity: AlertSeverity.danger),
    ]);
    isLoading.value = false;
  }
}
