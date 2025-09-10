import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/mechanic_dashboard_controller.dart';
import '../models/maintenance_ticket.dart';

class MechanicDashboardScreen extends StatelessWidget {
  MechanicDashboardScreen({super.key});
  final MechanicDashboardController c = Get.put(MechanicDashboardController());

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: cs.surfaceContainerHighest,
      appBar: AppBar(
        title: Text('Mechanic Dashboard', style: text.titleLarge?.copyWith(color: cs.onSurface, fontWeight: FontWeight.w800)),
        backgroundColor: cs.surface,
        elevation: 0.5,
        actions: [
          IconButton(
            onPressed: () => Get.toNamed('/adminAlerts'),
            icon: Icon(Icons.notifications_none, color: cs.onSurfaceVariant),
          ),
        ],
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async => c.refresh(),
          color: cs.primary,
          child: Obx(() {
            if (c.isLoading.value) return Center(child: CircularProgressIndicator(color: cs.primary));
            return ListView(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 16),
              children: [
                // _welcomeHeader(text, cs),
                // const SizedBox(height: 16),
                Text('Maintenance Tickets', style: text.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
                const SizedBox(height: 12),
                ...c.tickets.map((t) => _ticketCard(context, t)).toList(),
                const SizedBox(height: 12),
                _failedInspectionsButton(onTap: c.viewFailedInspections),
              ],
            );
          }),
        ),
      ),
    );
  }

  Widget _welcomeHeader(TextTheme text, ColorScheme cs) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
      decoration: BoxDecoration(color: cs.surface, borderRadius: BorderRadius.circular(14), boxShadow: [
        BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 2)),
      ]),
      child: Row(
        children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Welcome,', style: text.labelLarge?.copyWith(color: cs.onSurfaceVariant)),
              const SizedBox(height: 2),
              Text(c.userName.value, style: text.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
            ]),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: cs.primary.withOpacity(0.12),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: cs.primary.withOpacity(0.28), width: 1),
            ),
            child: Text('Mechanic', style: text.labelLarge?.copyWith(color: cs.primary, fontWeight: FontWeight.w800)),
          ),
        ],
      ),
    );
  }

  Widget _ticketCard(BuildContext context, MaintenanceTicket t) {
    final cs = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    Widget priorityChip(TicketPriority p) {
      late String label;
      late Color bg;
      late Color fg;
      switch (p) {
        case TicketPriority.high:
          label = 'High';
          bg = const Color(0xFFFFE3E3);
          fg = const Color(0xFFDF6464);
          break;
        case TicketPriority.medium:
          label = 'Medium';
          bg = const Color(0xFFFFEDD5);
          fg = const Color(0xFFED8936);
          break;
        case TicketPriority.low:
          label = 'Low';
          bg = const Color(0xFFE6FFED);
          fg = const Color(0xFF38A169);
          break;
      }
      if (Get.isDarkMode) bg = Color.alphaBlend(cs.surface.withOpacity(0.25), bg);
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(16)),
        child: Text(label, style: text.labelLarge?.copyWith(color: fg, fontWeight: FontWeight.w800)),
      );
    }

    String statusText(TicketStatus s) => switch (s) {
      TicketStatus.open => 'Open',
      TicketStatus.inProgress => 'In Progress',
      TicketStatus.resolved => 'Resolved',
    };

    return GestureDetector(
      onTap: () => Get.toNamed('/mechanicTicketDetail'),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: cs.surface, borderRadius: BorderRadius.circular(14), boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 10, offset: const Offset(0, 3)),
        ]),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(
                  children: [
                    Expanded(
                      child: Text('${t.busId}: ${t.title}',
                          style: text.titleMedium?.copyWith(fontWeight: FontWeight.w800, color: cs.onSurface)),
                    ),
                    const SizedBox(width: 8),
                    priorityChip(t.priority),
                  ],
                ),
                const SizedBox(height: 8),
                Text(t.reportedLabel, style: text.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
              ]),
            ),
            const SizedBox(width: 12),
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(statusText(t.status), style: text.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _failedInspectionsButton({required VoidCallback onTap}) {
    final cs = Get.context!.theme.colorScheme;
    final text = Get.context!.theme.textTheme;
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: cs.surface,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 10, offset: const Offset(0, 3))],
        ),
        child: Row(
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(color: cs.primary.withOpacity(0.12), borderRadius: BorderRadius.circular(8)),
              child: Icon(Icons.folder_open_rounded, color: cs.primary, size: 18),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text('View Failed Inspections',
                  style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700, color: cs.primary)),
            ),
            Icon(Icons.chevron_right, color: cs.onSurfaceVariant),
          ],
        ),
      ),
    );
  }
}
