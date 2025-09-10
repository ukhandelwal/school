import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/admin_directory_controller.dart';

class AdminBusesScreen extends StatelessWidget {
  AdminBusesScreen({super.key});
  final AdminDirectoryController c = Get.put(AdminDirectoryController());

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: cs.surfaceContainerHighest,
      appBar: AppBar(
        title: const Text('Buses'),
        actions: [
          IconButton(onPressed: () => c.onInit(), icon: const Icon(Icons.refresh)),
        ],
      ),
      body: Obx(() {
        if (c.isLoading.value) {
          return Center(child: CircularProgressIndicator(color: cs.primary));
        }
        return ListView.separated(
          padding: const EdgeInsets.all(12),
          itemCount: c.buses.length,
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder: (_, i) {
            final b = c.buses[i];
            return Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: cs.surface,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 2))],
              ),
              child: Row(
                children: [
                  Icon(Icons.directions_bus_filled, color: cs.primary),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(b['id'], style: text.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                      const SizedBox(height: 4),
                      Text(b['route'], style: text.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                      Text('Driver: ${b['driver']}', style: text.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                    ]),
                  ),
                  Icon(Icons.chevron_right, color: cs.onSurfaceVariant),
                ],
              ),
            );
          },
        );
      }),
    );
  }
}
