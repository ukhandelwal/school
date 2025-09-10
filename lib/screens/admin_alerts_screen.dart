import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/admin_alerts_controller.dart';
import '../models/admin_alert.dart';

class AdminAlertsScreen extends StatelessWidget {
  AdminAlertsScreen({super.key});
  final AdminAlertsController c = Get.put(AdminAlertsController());

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Alerts Center')),
      backgroundColor: cs.surfaceContainerHighest,
      body: Obx(() {
        if (c.isLoading.value) return Center(child: CircularProgressIndicator(color: cs.primary));

        final all = c.alerts.where((a) {
          switch (c.filter.value) {
            case 'Warning': return a.severity == AlertSeverity.warning;
            case 'Danger': return a.severity == AlertSeverity.danger;
            default: return true;
          }
        }).toList();

        return Column(
          children: [
            const SizedBox(height: 8),
            _filterChips(),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: all.length,
                itemBuilder: (_, i) => _alertTile(all[i]),
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget _filterChips() {
    final cs = Get.context!.theme.colorScheme;
    final options = ['All', 'Warning', 'Danger'];
    return Wrap(
      spacing: 8,
      children: options.map((o) {
        final selected = c.filter.value == o;
        return ChoiceChip(
          label: Text(o),
          selected: selected,
          onSelected: (_) => c.filter.value = o,
          selectedColor: cs.primary.withOpacity(0.15),
          labelStyle: TextStyle(color: selected ? cs.primary : cs.onSurface),
        );
      }).toList(),
    );
  }

  Widget _alertTile(AdminAlert a) {
    final cs = Get.context!.theme.colorScheme;
    final text = Get.context!.theme.textTheme;
    final Color stripe = switch (a.severity) {
      AlertSeverity.warning => const Color(0xFFF6AD55),
      AlertSeverity.danger => const Color(0xFFEF6C6C),
      AlertSeverity.info => cs.primary,
    };
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(width: 4, height: 40, decoration: BoxDecoration(color: stripe, borderRadius: BorderRadius.circular(3))),
          const SizedBox(width: 10),
          Expanded(child: Text(a.message, style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700))),
          Icon(Icons.more_vert, color: cs.onSurfaceVariant),
        ],
      ),
    );
  }
}
