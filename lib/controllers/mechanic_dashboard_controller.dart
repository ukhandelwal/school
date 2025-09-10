import 'package:get/get.dart';
import '../models/maintenance_ticket.dart';

class MechanicDashboardController extends GetxController {
  final userName = 'Jane Smith'.obs;
  final role = 'Mechanic'.obs;

  final isLoading = true.obs;
  final tickets = <MaintenanceTicket>[].obs;

  @override
  void onInit() {
    super.onInit();
    _load();
  }

  Future<void> _load() async {
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 420));
    // mock same as design
    final now = DateTime.now();
    tickets.assignAll([
      MaintenanceTicket(
        id: 't1',
        busId: 'Bus-102',
        title: 'Brake fluid leak',
        reportedAt: DateTime(now.year, now.month, 8),
        priority: TicketPriority.high,
        status: TicketStatus.open,
      ),
      MaintenanceTicket(
        id: 't2',
        busId: 'Bus-105',
        title: 'Check engine light',
        reportedAt: DateTime(now.year, now.month, 8),
        priority: TicketPriority.medium,
        status: TicketStatus.inProgress,
      ),
      MaintenanceTicket(
        id: 't3',
        busId: 'Bus-101',
        title: 'Tire pressure sensor fault',
        reportedAt: DateTime(now.year, now.month, 9),
        priority: TicketPriority.low,
        status: TicketStatus.open,
      ),
      MaintenanceTicket(
        id: 't4',
        busId: 'Bus-103',
        title: 'Cracked windshield',
        reportedAt: DateTime(now.year, now.month, 6),
        priority: TicketPriority.high,
        status: TicketStatus.resolved,
      ),
    ]);
    isLoading.value = false;
  }

  void refresh() => _load();

  void openTicket(MaintenanceTicket t) {
    Get.snackbar('Ticket', '${t.busId} • ${t.title}', snackPosition: SnackPosition.BOTTOM);
  }

  void viewFailedInspections() {
    Get.snackbar('Inspections', 'Showing failed inspections…', snackPosition: SnackPosition.BOTTOM);
  }
}
