// lib/views/mechanic_ticket_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/mechanic_ticket_detail_controller.dart';
import '../models/maintenance_ticket.dart';

class MechanicTicketDetailScreen extends StatelessWidget {
  MechanicTicketDetailScreen({super.key});

  final MechanicTicketDetailController c = Get.put(
    MechanicTicketDetailController(),
  );

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: cs.surfaceContainerHighest,
      body: SafeArea(
        child: Obx(() {
          if (c.isLoading.value) {
            return Center(child: CircularProgressIndicator(color: cs.primary));
          }

          if (c.ticket.value == null) {
            return _buildErrorState(cs, text);
          }

          final t = c.ticket.value!;
          return ListView(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 16),
            children: [
              // _header(text, cs),
              // const SizedBox(height: 16),
              _backLink(),
              const SizedBox(height: 10),
              Text(
                'Ticket ${t.id}',
                style: text.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w900,
                  color: cs.onSurface,
                ),
              ),
              const SizedBox(height: 12),
              _detailsCard(t),
              const SizedBox(height: 12),
              _driverNotesCard(t),
              const SizedBox(height: 12),
              _logWorkCard(),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildErrorState(ColorScheme cs, TextTheme text) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 64, color: cs.error),
          const SizedBox(height: 16),
          Text(
            'Unable to load ticket',
            style: text.headlineSmall?.copyWith(color: cs.onSurface),
          ),
          const SizedBox(height: 8),
          Text(
            'Please try again later',
            style: text.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => Get.back(),
            child: const Text('Go Back'),
          ),
        ],
      ),
    );
  }

  Widget _header(TextTheme text, ColorScheme cs) {
    return Container(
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
                Text(
                  'Welcome,',
                  style: text.labelLarge?.copyWith(color: cs.onSurfaceVariant),
                ),
                const SizedBox(height: 2),
                Text(
                  'Jane Smith',
                  style: text.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: cs.onSurface,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: cs.primary.withOpacity(0.12),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: cs.primary.withOpacity(0.28), width: 1),
            ),
            child: Text(
              'Mechanic',
              style: text.labelLarge?.copyWith(
                color: cs.primary,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _backLink() {
    final cs = Get.context!.theme.colorScheme;
    final text = Get.context!.theme.textTheme;
    return InkWell(
      onTap: () => Get.back(),
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.arrow_back_ios_new_rounded, size: 16, color: cs.primary),
            const SizedBox(width: 6),
            Text(
              'All Tickets',
              style: text.bodyMedium?.copyWith(
                color: cs.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailsCard(MaintenanceTicket t) {
    final cs = Get.context!.theme.colorScheme;
    final text = Get.context!.theme.textTheme;
    Color prBg;
    Color prFg;
    switch (t.priority) {
      case TicketPriority.high:
        prBg = const Color(0xFFFFE3E3);
        prFg = const Color(0xFFDF6464);
        break;
      case TicketPriority.medium:
        prBg = const Color(0xFFFFEDD5);
        prFg = const Color(0xFFED8936);
        break;
      case TicketPriority.low:
        prBg = const Color(0xFFE6FFED);
        prFg = const Color(0xFF38A169);
        break;
    }
    if (Get.isDarkMode)
      prBg = Color.alphaBlend(cs.surface.withOpacity(0.25), prBg);

    final statusText = switch (t.status) {
      TicketStatus.open => 'Open',
      TicketStatus.inProgress => 'In Progress',
      TicketStatus.resolved => 'Resolved',
    };

    return Container(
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Details',
            style: text.titleLarge?.copyWith(
              fontWeight: FontWeight.w900,
              color: cs.onSurface,
            ),
          ),
          const SizedBox(height: 12),
          _kv('Vehicle:', t.busId),
          _kv('Issue:', t.issue ?? ''),
          Row(
            children: [
              Text(
                'Priority:',
                style: text.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: cs.onSurface,
                ),
              ),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: prBg,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  t.priority == TicketPriority.high
                      ? 'High'
                      : t.priority == TicketPriority.medium
                      ? 'Medium'
                      : 'Low',
                  style: text.labelLarge?.copyWith(
                    color: prFg,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          _kv('Status:', statusText),
          _kv('Reported by:', t.reportedBy ?? ''),
          _kv('Reported on:', '${t.reportedAt?.day}/${t.reportedAt?.month}/${t.reportedAt?.year} ${t.reportedAt?.hour}:${t.reportedAt?.minute.toString().padLeft(2, '0')}'),
        ],
      ),
    );
  }

  Widget _driverNotesCard(MaintenanceTicket t) {
    final cs = Get.context!.theme.colorScheme;
    final text = Get.context!.theme.textTheme;
    return Container(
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Driver Notes',
            style: text.titleLarge?.copyWith(
              fontWeight: FontWeight.w900,
              color: cs.onSurface,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            t.driverNotes ?? '—',
            style: text.bodyLarge?.copyWith(color: cs.onSurface),
          ),
        ],
      ),
    );
  }

  Widget _logWorkCard() {
    final cs = Get.context!.theme.colorScheme;
    final text = Get.context!.theme.textTheme;
    return Container(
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Log Work',
            style: text.titleLarge?.copyWith(
              fontWeight: FontWeight.w900,
              color: cs.onSurface,
            ),
          ),
          const SizedBox(height: 12),
          _notesField(),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: Obx(() {
              final busy = c.isLoading.value;
              return ElevatedButton(
                onPressed: busy ? null : c.markResolved,
                style: ElevatedButton.styleFrom(
                  backgroundColor: cs.primary,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: busy
                    ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation(Colors.white),
                  ),
                )
                    : Text(
                  'Mark as Resolved',
                  style: text.titleMedium?.copyWith(
                    color: cs.onPrimary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _notesField() {
    final cs = Get.context!.theme.colorScheme;
    final text = Get.context!.theme.textTheme;
    return TextField(
      minLines: 4,
      maxLines: 6,
      onChanged: c.setNotes,
      decoration: InputDecoration(
        hintText: 'Resolution notes...',
        hintStyle: text.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
        filled: true,
        fillColor: cs.surface,
        contentPadding: const EdgeInsets.all(12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: cs.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: cs.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: cs.primary, width: 1.6),
        ),
      ),
    );
  }

  Widget _kv(String k, String v) {
    final cs = Get.context!.theme.colorScheme;
    final text = Get.context!.theme.textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: RichText(
        text: TextSpan(
          text: '$k ',
          style: text.titleMedium?.copyWith(
            fontWeight: FontWeight.w800,
            color: cs.onSurface,
          ),
          children: [
            TextSpan(
              text: v,
              style: text.titleMedium?.copyWith(
                fontWeight: FontWeight.w500,
                color: cs.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}