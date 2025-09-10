import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/mechanic_home_controller.dart';
import '../models/maintenance_ticket.dart';

class MechanicHomeScreen extends StatelessWidget {
  MechanicHomeScreen({super.key});
  final MechanicHomeController c = Get.put(MechanicHomeController());

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: cs.surfaceContainerHighest,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async => c.refreshTickets(),
          color: cs.primary,
          child: Obx(() {
            if (c.isLoading.value) {
              return Center(child: CircularProgressIndicator(color: cs.primary));
            }
            return ListView(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 16),
              children: [
                // Welcome header
                Container(
                  padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
                  decoration: BoxDecoration(
                    color: cs.surface,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Welcome,',
                                style: text.labelLarge?.copyWith(color: cs.onSurfaceVariant)),
                            const SizedBox(height: 2),
                            Text(c.userName.value,
                                style: text.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.w800,
                                  color: cs.onSurface,
                                )),
                          ],
                        ),
                      ),
                      _rolePill(c.role.value),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Text('Maintenance Tickets',
                      style: text.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: cs.onSurface,
                      )),
                ),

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

  Widget _rolePill(String role) {
    final cs = Get.context!.theme.colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: cs.primary.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: cs.primary.withOpacity(0.28), width: 1),
      ),
      child: Text(
        role,
        style: Get.context!.theme.textTheme.labelLarge?.copyWith(
          color: cs.primary,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }

  Widget _ticketCard(BuildContext context, MaintenanceTicket t) {
    final cs = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    final pr = _priorityChip(context, t.priority);
    final st = _statusText(context, t.status);

    return GestureDetector(
      onTap: () => c.openTicket(t),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: cs.surface,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Left column text
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title + priority chip
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          '${t.busId}: ${t.title}',
                          style: text.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: cs.onSurface,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      pr,
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    t.reportedLabel,
                    style: text.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            // Status to the right
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const SizedBox(height: 4),
                st,
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _priorityChip(BuildContext context, TicketPriority p) {
    final cs = Theme.of(context).colorScheme;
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
    // Slightly blend with theme in dark mode
    if (Get.isDarkMode) {
      bg = Color.alphaBlend(cs.surface.withOpacity(0.25), bg);
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(label,
          style: Theme.of(context)
              .textTheme
              .labelLarge
              ?.copyWith(color: fg, fontWeight: FontWeight.w800)),
    );
  }

  Widget _statusText(BuildContext context, TicketStatus s) {
    final cs = Theme.of(context).colorScheme;
    late String label;
    late Color color;
    switch (s) {
      case TicketStatus.open:
        label = 'Open';
        color = cs.onSurfaceVariant;
        break;
      case TicketStatus.inProgress:
        label = 'In Progress';
        color = cs.primary;
        break;
      case TicketStatus.resolved:
        label = 'Resolved';
        color = cs.onSurfaceVariant;
        break;
    }
    return Text(label,
        style:
        Theme.of(context).textTheme.bodyMedium?.copyWith(color: color));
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
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: cs.primary.withOpacity(0.12),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(Icons.folder_open_rounded, color: cs.primary, size: 18),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text('View Failed Inspections',
                  style: text.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: cs.primary,
                  )),
            ),
            Icon(Icons.chevron_right, color: cs.onSurfaceVariant),
          ],
        ),
      ),
    );
  }
}
