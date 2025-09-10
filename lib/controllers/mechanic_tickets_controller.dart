import 'package:get/get.dart';
import '../models/maintenance_ticket.dart';

class MechanicTicketsController extends GetxController {
  final isLoading = true.obs;
  final filter = 'All'.obs; // All/Open/In Progress/Resolved
  final tickets = <MaintenanceTicket>[].obs;

  @override
  void onInit() {
    super.onInit();
    _load();
  }

  Future<void> _load() async {
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 300));
    // Could reuse from dashboard; mock again
    tickets.assignAll([...ticketsFromMock()]);
    isLoading.value = false;
  }

  List<MaintenanceTicket> ticketsFromMock() => [
    MaintenanceTicket(
      id: 't1',
      busId: 'Bus-102',
      title: 'Brake fluid leak',
      reportedAt: DateTime.now().subtract(const Duration(days: 2)),
      priority: TicketPriority.high,
      status: TicketStatus.open,
    ),
    MaintenanceTicket(
      id: 't2',
      busId: 'Bus-105',
      title: 'Check engine light',
      reportedAt: DateTime.now().subtract(const Duration(days: 2)),
      priority: TicketPriority.medium,
      status: TicketStatus.inProgress,
    ),
    MaintenanceTicket(
      id: 't3',
      busId: 'Bus-103',
      title: 'Cracked windshield',
      reportedAt: DateTime.now().subtract(const Duration(days: 4)),
      priority: TicketPriority.high,
      status: TicketStatus.resolved,
    ),
  ];
}
