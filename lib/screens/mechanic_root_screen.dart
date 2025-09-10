import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:school/screens/admin_live_map_screen.dart';
import '../controllers/mechanic_root_controller.dart';
import 'mechanic_dashboard_screen.dart';
import 'mechanic_tickets_screen.dart';
import 'mechanic_reports_screen.dart';
import 'mechanic_settings_screen.dart';

class MechanicRootScreen extends StatelessWidget {
  MechanicRootScreen({super.key});
  final MechanicRootController c = Get.put(MechanicRootController());

  final pages = <Widget>[
    MechanicDashboardScreen(),
    MechanicTicketsScreen(),
    AdminLiveMapScreen(),
    MechanicReportsScreen(),
    MechanicSettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        body: IndexedStack(index: c.index.value, children: pages),
        bottomNavigationBar: NavigationBar(
          selectedIndex: c.index.value,
          onDestinationSelected: c.setIndex,
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
            NavigationDestination(icon: Icon(Icons.assignment_outlined), selectedIcon: Icon(Icons.assignment), label: 'Tickets'),
            NavigationDestination(icon: Icon(Icons.map_outlined), selectedIcon: Icon(Icons.map), label: 'Live'),
            NavigationDestination(icon: Icon(Icons.bar_chart_outlined), selectedIcon: Icon(Icons.bar_chart), label: 'Reports'),
            NavigationDestination(icon: Icon(Icons.settings_outlined), selectedIcon: Icon(Icons.settings), label: 'Settings'),
          ],
        ),
      );
    });
  }
}
