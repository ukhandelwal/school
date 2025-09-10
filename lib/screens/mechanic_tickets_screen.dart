import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/mechanic_tickets_controller.dart';
import '../models/maintenance_ticket.dart';

class MechanicTicketsScreen extends StatelessWidget {
  MechanicTicketsScreen({super.key});
  final MechanicTicketsController c = Get.put(MechanicTicketsController());

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Tickets')),
      backgroundColor: cs.surfaceContainerHighest,
      body: Obx(() {
        if (c.isLoading.value) return Center(child: CircularProgressIndicator(color: cs.primary));

        final items = c.tickets.where((t) {
          return switch (c.filter.value) {
            'Open' => t.status == TicketStatus.open,
            'In Progress' => t.status == TicketStatus.inProgress,
            'Resolved' => t.status == TicketStatus.resolved,
            _ => true,
          };
        }).toList();

        return Column(
          children: [
            const SizedBox(height: 8),
            _filters(),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: items.length,
                itemBuilder: (_, i) => _ticketTile(items[i]),
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget _filters() {
    final options = ['All', 'Open', 'In Progress', 'Resolved'];
    final cs = Get.context!.theme.colorScheme;
    return Obx(() {
      return Wrap(
        spacing: 8,
        children: options
            .map((o) => ChoiceChip(
          label: Text(o),
          selected: c.filter.value == o,
          onSelected: (_) => c.filter.value = o,
          selectedColor: cs.primary.withOpacity(0.15),
          labelStyle:
          TextStyle(color: c.filter.value == o ? cs.primary : Get.context!.theme.colorScheme.onSurface),
        ))
            .toList(),
      );
    });
  }

  Widget _ticketTile(MaintenanceTicket t) {
    final cs = Get.context!.theme.colorScheme;
    final text = Get.context!.theme.textTheme;
    Color bg;
    Color fg;
    switch (t.priority) {
      case TicketPriority.high:
        bg = const Color(0xFFFFE3E3);
        fg = const Color(0xFFDF6464);
        break;
      case TicketPriority.medium:
        bg = const Color(0xFFFFEDD5);
        fg = const Color(0xFFED8936);
        break;
      case TicketPriority.low:
        bg = const Color(0xFFE6FFED);
        fg = const Color(0xFF38A169);
        break;
    }
    if (Get.isDarkMode) bg = Color.alphaBlend(cs.surface.withOpacity(0.25), bg);

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('${t.busId}: ${t.title}', style: text.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 4),
              Text(t.reportedLabel, style: text.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
            ]),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(16)),
            child: Text(
              switch (t.status) { TicketStatus.open => 'Open', TicketStatus.inProgress => 'In Progress', TicketStatus.resolved => 'Resolved' },
              style: text.labelLarge?.copyWith(color: fg, fontWeight: FontWeight.w800),
            ),
          ),
          const SizedBox(width: 8),
          Icon(Icons.chevron_right, color: cs.onSurfaceVariant),
        ],
      ),
    );
  }
}
