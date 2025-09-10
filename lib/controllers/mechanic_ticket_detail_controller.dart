// lib/controllers/mechanic_ticket_detail_controller.dart
import 'package:get/get.dart';
import '../models/maintenance_ticket.dart';
import 'package:flutter/material.dart';
class MechanicTicketDetailController extends GetxController {
  final ticket = Rxn<MaintenanceTicket>();
  final isLoading = true.obs;
  final notesCtrl = Rx<String>('');

  @override
  void onInit() {
    super.onInit();
    _loadFromArgs();
  }

  void _loadFromArgs() async {
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 200));

    final arg = Get.arguments;
    if (arg is MaintenanceTicket) {
      ticket.value = arg;
    } else if (arg is Map) {
      ticket.value = MaintenanceTicket(
        id: arg['id'] ?? 'M001',
        busId: arg['busId'] ?? 'Bus-101',
        issue: arg['issue'] ?? 'Brake system malfunction',
        priority: (arg['priority'] ?? 'high') == 'high'
            ? TicketPriority.high
            : (arg['priority'] == 'low'
            ? TicketPriority.low
            : TicketPriority.medium),
        status: (arg['status'] ?? 'open') == 'resolved'
            ? TicketStatus.resolved
            : (arg['status'] == 'inProgress'
            ? TicketStatus.inProgress
            : TicketStatus.open),
        reportedBy: arg['reportedBy'] ?? 'John Driver',
        driverNotes: arg['driverNotes'] ?? 'Brakes feel spongy and making grinding noise when applied. Needs immediate attention.',
        title: arg['title'] ?? 'Brake System Issue',
        reportedAt: arg['reportedAt'] ?? DateTime(2023, 11, 15, 9, 30),
      );
    } else {
      // Load mock data if no arguments are provided
      _loadMockData();
    }
    isLoading.value = false;
  }

  void _loadMockData() {
    ticket.value = MaintenanceTicket(
      id: 'M001',
      busId: 'Bus-101',
      issue: 'Brake system malfunction',
      priority: TicketPriority.high,
      status: TicketStatus.open,
      reportedBy: 'John Driver',
      driverNotes: 'Brakes feel spongy and making grinding noise when applied. Needs immediate attention.',
      title: 'Brake System Issue',
      reportedAt: DateTime(2023, 11, 15, 9, 30),
    );
  }

  void setNotes(String v) => notesCtrl.value = v;

  Future<void> markResolved() async {
    if (ticket.value == null) return;
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 350));
    ticket.update((t) {
      if (t != null) t.status = TicketStatus.resolved;
    });
    isLoading.value = false;
    Get.snackbar(
      'Ticket Resolved',
      'Ticket ${ticket.value?.id} has been marked as resolved',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green[100],
    );
    Get.back(result: {'resolved': true, 'notes': notesCtrl.value});
  }
}