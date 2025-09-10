import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/admin_reports_controller.dart';

class AdminReportsScreen extends StatelessWidget {
  AdminReportsScreen({super.key});
  final AdminReportsController c = Get.put(AdminReportsController());

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Reports & Analytics')),
      body: Obx(() {
        if (c.isLoading.value) {
          return Center(child: CircularProgressIndicator(color: cs.primary));
        }
        return ListView(
          padding: const EdgeInsets.all(12),
          children: [
            Row(children: [
              _kpi('Trips', c.monthTrips.value.toString(), cs, text),
              const SizedBox(width: 8),
              _kpi('Hours', c.hoursDriven.value.toString(), cs, text),
              const SizedBox(width: 8),
              _kpi('Incidents', c.incidents.value.toString(), cs, text),
            ]),
            const SizedBox(height: 12),
            _reportTile('Daily Trip Report', Icons.assignment, () {}),
            _reportTile('Weekly Performance', Icons.bar_chart, () {}),
            _reportTile('Fuel Consumption', Icons.local_gas_station, () {}),
            _reportTile('Maintenance Log', Icons.build, () {}),
          ],
        );
      }),
    );
  }

  Widget _kpi(String label, String value, ColorScheme cs, TextTheme text) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: cs.surface,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)],
        ),
        child: Column(
          children: [
            Text(value, style: text.headlineSmall?.copyWith(color: cs.primary, fontWeight: FontWeight.w900)),
            const SizedBox(height: 4),
            Text(label, style: text.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
          ],
        ),
      ),
    );
  }

  Widget _reportTile(String title, IconData icon, VoidCallback onTap) {
    final cs = Get.context!.theme.colorScheme;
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
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: cs.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
            child: Icon(icon, color: cs.primary),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(title, style: Get.context!.theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700))),
          Icon(Icons.chevron_right, color: cs.onSurfaceVariant),
        ],
      ),
    );
  }
}
