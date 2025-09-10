import 'package:get/get.dart';
import '../models/maintenance_ticket.dart';

class MechanicHomeController extends GetxController {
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
    await Future.delayed(const Duration(milliseconds: 450));
    tickets.assignAll(_mockTickets());
    isLoading.value = false;
  }

  void refreshTickets() => _load();

  void openTicket(MaintenanceTicket t) {
    Get.snackbar('Ticket', '${t.busId} • ${t.title}');
  }

  void viewFailedInspections() {
    Get.snackbar('Inspections', 'Showing failed inspections...');
  }

  List<MaintenanceTicket> _mockTickets() {
    final now = DateTime.now();
    return [
      MaintenanceTicket(
        id: 't1',
        busId: 'Bus-102',
        title: 'Brake fluid leak',
        reportedAt: DateTime(now.year, now.month, 8, 10),
        priority: TicketPriority.high,
        status: TicketStatus.open,
      ),
      MaintenanceTicket(
        id: 't2',
        busId: 'Bus-105',
        title: 'Check engine light',
        reportedAt: DateTime(now.year, now.month, 8, 10),
        priority: TicketPriority.medium,
        status: TicketStatus.inProgress,
      ),
      MaintenanceTicket(
        id: 't3',
        busId: 'Bus-101',
        title: 'Tire pressure sensor fault',
        reportedAt: DateTime(now.year, now.month, 9, 10),
        priority: TicketPriority.low,
        status: TicketStatus.open,
      ),
      MaintenanceTicket(
        id: 't4',
        busId: 'Bus-103',
        title: 'Cracked windshield',
        reportedAt: DateTime(now.year, now.month, 6, 10),
        priority: TicketPriority.high,
        status: TicketStatus.resolved,
      ),
    ];
  }
}
