import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/admin_home_controller.dart';
import '../models/admin_alert.dart';
import '../models/admin_active_trip.dart';

class AdminDashboardScreen extends StatelessWidget {
  AdminDashboardScreen({super.key});
  final AdminHomeController c = Get.put(AdminHomeController());

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: cs.surfaceContainerHighest,
      appBar: AppBar(
        title: Text('Admin Dashboard', style: text.titleLarge?.copyWith(color: cs.onSurface, fontWeight: FontWeight.w800)),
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
          color: cs.primary,
          onRefresh: () async => c.refreshAll(),
          child: Obx(() {
            if (c.isLoading.value) {
              return Center(child: CircularProgressIndicator(color: cs.primary));
            }
            return ListView(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 20),
              children: [
                // _welcomeHeader(text, cs),
                // const SizedBox(height: 16),
                // _quickStats(text, cs),
                // const SizedBox(height: 12),
                _sectionTitle('Live Operations', text, cs),
                const SizedBox(height: 8),
                _alertsCard(context),
                const SizedBox(height: 12),
                _activeTripsCard(context),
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
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Welcome,', style: text.labelLarge?.copyWith(color: cs.onSurfaceVariant)),
              const SizedBox(height: 2),
              Text(c.userName.value, style: text.headlineSmall?.copyWith(fontWeight: FontWeight.w800, color: cs.onSurface)),
            ]),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: cs.primary.withOpacity(0.12),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: cs.primary.withOpacity(0.28)),
            ),
            child: Text('Admin', style: text.labelLarge?.copyWith(color: cs.primary, fontWeight: FontWeight.w800)),
          ),
        ],
      ),
    );
  }

  Widget _quickStats(TextTheme text, ColorScheme cs) {
    // creative small metrics cards
    final items = [
      _metric('Active Trips', c.activeTrips.length.toString(), Icons.route),
      _metric('Alerts', c.alerts.length.toString(), Icons.notifications_active),
      _metric('On Time', c.activeTrips.where((t) => t.status == TripPunctuality.onTime).length.toString(), Icons.check_circle),
      _metric('Delayed', c.activeTrips.where((t) => t.status == TripPunctuality.delayed).length.toString(), Icons.error_outline),
    ];
    return Row(
      children: items
          .map((w) => Expanded(child: Padding(padding: const EdgeInsets.symmetric(horizontal: 4), child: w)))
          .toList(),
    );
  }

  Widget _metric(String label, String value, IconData icon) {
    final cs = Get.context!.theme.colorScheme;
    final text = Get.context!.theme.textTheme;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(color: cs.primary.withOpacity(0.12), borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: cs.primary, size: 18),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(value, style: text.titleMedium?.copyWith(fontWeight: FontWeight.w900, color: cs.onSurface)),
              const SizedBox(height: 2),
              Text(label, style: text.labelMedium?.copyWith(color: cs.onSurfaceVariant)),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title, TextTheme text, ColorScheme cs) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Text(title, style: text.headlineSmall?.copyWith(fontWeight: FontWeight.w800, color: cs.onSurface)),
    );
  }

  Widget _alertsCard(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Container(
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 10, offset: const Offset(0, 3))],
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Urgent Alerts', style: text.titleLarge?.copyWith(fontWeight: FontWeight.w900, color: cs.onSurface)),
          const SizedBox(height: 14),
          ...c.alerts.map((a) => _alertRow(context, a)).toList(),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () => Get.toNamed('/adminAlerts'),
              child: const Text('View all'),
            ),
          ),
        ]),
      ),
    );
  }

  Widget _alertRow(BuildContext context, AdminAlert a) {
    final cs = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final Color stripe = switch (a.severity) {
      AlertSeverity.warning => const Color(0xFFF6AD55),
      AlertSeverity.danger => const Color(0xFFEF6C6C),
      AlertSeverity.info => cs.primary,
    };
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(width: 4, height: 44, decoration: BoxDecoration(color: stripe, borderRadius: BorderRadius.circular(3))),
          const SizedBox(width: 10),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(a.message, style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700, color: cs.onSurface)),
              const SizedBox(height: 6),
              Text(_formatTime(a.time), style: text.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
            ]),
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime t) {
    final hh = t.hour % 12 == 0 ? 12 : t.hour % 12;
    final mm = t.minute.toString().padLeft(2, '0');
    final ampm = t.hour < 12 ? 'AM' : 'PM';
    return '$hh:$mm $ampm';
  }

  Widget _activeTripsCard(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Container(
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 10, offset: const Offset(0, 3))],
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 8, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Active Trips (${c.activeTrips.length})', style: text.titleLarge?.copyWith(fontWeight: FontWeight.w900, color: cs.onSurface)),
            const SizedBox(height: 8),
            ...c.activeTrips.map((t) => _tripRow(context, t)).expand((w) sync* {
              yield const Divider(height: 1);
              yield w;
            }).skip(1).toList(),
          ],
        ),
      ),
    );
  }

  Widget _tripRow(BuildContext context, AdminActiveTrip t) {
    final cs = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return InkWell(
      onTap: () => Get.toNamed('/adminDetails', arguments: t.id),
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(0, 12, 8, 12),
        child: Row(
          children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(t.title, style: text.titleMedium?.copyWith(fontWeight: FontWeight.w900, color: cs.onSurface)),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(Icons.directions_bus_filled, size: 16, color: cs.onSurfaceVariant),
                    const SizedBox(width: 6),
                    Text(t.busId, style: text.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                    const SizedBox(width: 14),
                    Icon(Icons.person, size: 16, color: cs.onSurfaceVariant),
                    const SizedBox(width: 6),
                    Text('${t.riders}/${t.capacity}', style: text.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                  ],
                ),
              ]),
            ),
            _statusChip(t.status),
            const SizedBox(width: 8),
            Icon(Icons.arrow_right_alt_rounded, color: cs.onSurfaceVariant),
          ],
        ),
      ),
    );
  }

  Widget _statusChip(TripPunctuality s) {
    final cs = Get.context!.theme.colorScheme;
    late String label;
    late Color bg;
    late Color fg;

    switch (s) {
      case TripPunctuality.onTime:
        label = 'On Time';
        bg = const Color(0xFFE6FFED);
        fg = const Color(0xFF38A169);
        break;
      case TripPunctuality.delayed:
        label = 'Delayed';
        bg = const Color(0xFFFFE3E6);
        fg = const Color(0xFFE05360);
        break;
    }
    if (Get.isDarkMode) bg = Color.alphaBlend(cs.surface.withOpacity(0.25), bg);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(16)),
      child: Text(label, style: Get.context!.theme.textTheme.labelLarge?.copyWith(color: fg, fontWeight: FontWeight.w800)),
    );
  }
}
