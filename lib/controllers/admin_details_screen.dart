import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AdminDashboardDetailScreen extends StatelessWidget {
  const AdminDashboardDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final text = theme.textTheme;

    return Scaffold(
      backgroundColor: cs.surfaceContainerHighest,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // // Header with welcome message
              // _buildHeader(text, cs),
              // const SizedBox(height: 20),

              // Back to dashboard link
              _buildBackLink(cs, text),
              const SizedBox(height: 16),

              // Route title
              Text(
                'North Secondary AM',
                style: text.headlineLarge?.copyWith(
                  fontWeight: FontWeight.w900,
                  color: cs.onSurface,
                ),
              ),
              const SizedBox(height: 24),

              // Live Status Card
              _buildLiveStatusCard(cs, text),
              const SizedBox(height: 20),

              // Route Progress
              Text(
                'Route Progress',
                style: text.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: cs.onSurface,
                ),
              ),
              const SizedBox(height: 12),

              // Route Progress List
              _buildRouteProgressList(cs, text),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(TextTheme text, ColorScheme cs) {
    return Row(
      children: [
        const CircleAvatar(
          radius: 24,
          backgroundImage: NetworkImage('https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=100&h=100&fit=crop&crop=face'),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Welcome,',
                style: text.bodyMedium?.copyWith(
                  color: cs.onSurfaceVariant,
                ),
              ),
              Text(
                'Admin User',
                style: text.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: cs.onSurface,
                ),
              ),
            ],
          ),
        ),
        IconButton(
          icon: Icon(Icons.notifications_outlined, color: cs.onSurface),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildBackLink(ColorScheme cs, TextTheme text) {
    return InkWell(
      onTap: () => Get.back(),
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.arrow_back_ios_new_rounded, size: 16, color: cs.primary),
            const SizedBox(width: 6),
            Text(
              'Dashboard',
              style: text.bodyMedium?.copyWith(
                color: cs.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLiveStatusCard(ColorScheme cs, TextTheme text) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Live Status',
            style: text.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
              color: cs.onSurface,
            ),
          ),
          const SizedBox(height: 16),
          _buildStatusItem(Icons.person_outline, 'Driver: M. Roe', cs),
          const SizedBox(height: 12),
          _buildStatusItem(Icons.directions_bus_outlined, 'Vehicle: Bus-104', cs),
          const SizedBox(height: 12),
          _buildStatusItem(Icons.people_outline, 'Riders: 18 of 30 boarded', cs),
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(Icons.circle, color: Colors.green, size: 16),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Status: In Progress (On Time)',
                  style: text.bodyLarge?.copyWith(
                    color: cs.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatusItem(IconData icon, String text, ColorScheme cs) {
    return Row(
      children: [
        Icon(icon, color: cs.onSurfaceVariant, size: 20),
        const SizedBox(width: 12),
        Text(
          text,
          style: TextStyle(
            fontSize: 16,
            color: cs.onSurface,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildRouteProgressList(ColorScheme cs, TextTheme text) {
    return Column(
      children: [
        _buildRouteStop(
          'North Secondary',
          '07:00 AM',
          '18 / 18',
          true,
          true,
          cs,
        ),
        _buildRouteDivider(cs),
        _buildRouteStop(
          'Main St & 5th Ave',
          '07:15 AM',
          '10 / 12',
          true,
          false,
          cs,
        ),
        _buildRouteDivider(cs),
        _buildRouteStop(
          'Lincoln High',
          '07:30 AM',
          '0 / 2',
          false,
          false,
          cs,
        ),
      ],
    );
  }

  Widget _buildRouteStop(
      String name,
      String time,
      String riders,
      bool isCompleted,
      bool isFirst,
      ColorScheme cs,
      ) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Status indicator
          Column(
            children: [
              Icon(
                isCompleted ? Icons.check_circle : Icons.location_on,
                color: isCompleted ? Colors.green : Colors.blue,
                size: 24,
              ),
              if (!isCompleted)
                const SizedBox(height: 4),
              if (!isCompleted)
                Container(
                  width: 2,
                  height: 20,
                  color: cs.outlineVariant,
                ),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: cs.onSurface,
                    decoration: isCompleted ? TextDecoration.lineThrough : null,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  time,
                  style: TextStyle(
                    fontSize: 14,
                    color: cs.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Text(
            riders,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: isCompleted ? Colors.green : cs.onSurface,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRouteDivider(ColorScheme cs) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.only(left: 12),
      child: Row(
        children: [
          Container(
            width: 2,
            height: 20,
            color: cs.outlineVariant,
            margin: const EdgeInsets.only(left: 11),
          ),
        ],
      ),
    );
  }
}