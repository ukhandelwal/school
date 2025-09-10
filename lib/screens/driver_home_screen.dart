import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:school/screens/reports_screen.dart';
import 'package:school/screens/schedule_screen.dart';
import 'package:school/screens/settings_screen.dart';
import 'package:school/screens/trip_screen.dart';
import '../controllers/home_controller.dart';
import '../controllers/trip_controller.dart';
import '../models/trip.dart';

class DriverHomeScreen extends StatelessWidget {
  final HomeController controller = Get.put(HomeController());

  DriverHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: Obx(() => getWidget()),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildBottomNavigationBar() {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Obx(
        ()=> BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: const Color(0xFF4299E1),
          unselectedItemColor: const Color(0xFFA0AEC0),
          selectedLabelStyle: const TextStyle(fontSize: 12),
          unselectedLabelStyle: const TextStyle(fontSize: 12),
          currentIndex: controller.bodyValue.value,
          onTap: (index) {
           controller.updateValue(index);
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.directions_bus, size: 24),
              label: 'Trips',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.calendar_today, size: 24),
              label: 'Schedule',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.bar_chart, size: 24),
              label: 'Reports',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings, size: 24),
              label: 'Settings',
            ),
          ],
        ),
      ),
    );
  }

  Widget getWidget() {
    var index = controller.bodyValue.value;
    if (index == 0) {
      return TripScreen();
    } else if (index == 1) {
      return ScheduleScreen();
    } else if (index == 2) {
      return ReportsScreen();
    } else if (index == 3) {
      return SettingsScreen();
    } else {
      return TripScreen();
    }
  }
}
