import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'admin_dashboard_screen.dart';
import 'admin_buses_screen.dart';
import 'admin_drivers_screen.dart';
import 'admin_live_map_screen.dart';
import 'admin_reports_screen.dart';
import 'admin_settings_screen.dart';

class AdminRootController extends GetxController {
  final index = 0.obs;
  void setIndex(int i) => index.value = i;
}

class AdminRootScreen extends StatelessWidget {
  AdminRootScreen({super.key});
  final AdminRootController c = Get.put(AdminRootController());

  final pages = <Widget>[
    AdminDashboardScreen(),
    AdminBusesScreen(),
    AdminDriversScreen(),
    AdminLiveMapScreen(),
    AdminReportsScreen(),
    AdminSettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Obx(() {
      return Scaffold(
        backgroundColor: cs.surfaceContainerHighest,
        body: IndexedStack(index: c.index.value, children: pages),
        bottomNavigationBar: NavigationBar(
          selectedIndex: c.index.value,
          onDestinationSelected: c.setIndex,
          destinations: const [
            NavigationDestination(icon: Icon(Icons.dashboard_outlined), selectedIcon: Icon(Icons.dashboard), label: 'Home'),
            NavigationDestination(icon: Icon(Icons.directions_bus_filled_outlined), selectedIcon: Icon(Icons.directions_bus_filled), label: 'Buses'),
            NavigationDestination(icon: Icon(Icons.badge_outlined), selectedIcon: Icon(Icons.badge), label: 'Drivers'),
            NavigationDestination(icon: Icon(Icons.public_outlined), selectedIcon: Icon(Icons.public), label: 'Live'),
            NavigationDestination(icon: Icon(Icons.bar_chart_outlined), selectedIcon: Icon(Icons.bar_chart), label: 'Reports'),
            NavigationDestination(icon: Icon(Icons.settings_outlined), selectedIcon: Icon(Icons.settings), label: 'Settings'),
          ],
        ),
      );
    });
  }
}
