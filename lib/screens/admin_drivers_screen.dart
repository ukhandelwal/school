import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/admin_directory_controller.dart';

class AdminDriversScreen extends StatelessWidget {
  AdminDriversScreen({super.key});
  final AdminDirectoryController c = Get.put(AdminDirectoryController());

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: cs.surfaceContainerHighest,
      appBar: AppBar(title: const Text('Drivers')),
      body: Obx(() {
        if (c.isLoading.value) {
          return Center(child: CircularProgressIndicator(color: cs.primary));
        }
        return ListView.separated(
          padding: const EdgeInsets.all(12),
          itemCount: c.drivers.length,
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder: (_, i) {
            final d = c.drivers[i];
            return Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: cs.surface,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 2))],
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: cs.primary.withOpacity(0.12),
                    child: Icon(Icons.person, color: cs.primary),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(d['name'], style: text.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                      const SizedBox(height: 4),
                      Text('${d['bus']} • ${d['phone']}', style: text.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                    ]),
                  ),
                  Icon(Icons.call, color: cs.primary),
                ],
              ),
            );
          },
        );
      }),
    );
  }
}
