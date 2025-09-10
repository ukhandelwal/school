import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:school/screens/admin_alerts_screen.dart';
import 'package:school/screens/admin_buses_screen.dart';
import 'package:school/screens/admin_dashboard_screen.dart';
import 'package:school/screens/admin_drivers_screen.dart';
import 'package:school/screens/admin_home_screen.dart';
import 'package:school/screens/admin_live_map_screen.dart';
import 'package:school/screens/admin_reports_screen.dart';
import 'package:school/screens/admin_root_screen.dart';
import 'package:school/screens/admin_settings_screen.dart';
import 'package:school/screens/maps_screen.dart';
import 'package:school/screens/mechanic_dashboard_screen.dart';
import 'package:school/screens/mechanic_home_screen.dart';
import 'package:school/screens/mechanic_reports_screen.dart';
import 'package:school/screens/mechanic_root_screen.dart';
import 'package:school/screens/mechanic_settings_screen.dart';
import 'package:school/screens/mechanic_ticket_detail_screen.dart';
import 'package:school/screens/mechanic_tickets_screen.dart';
import 'package:school/screens/role_selection_screen.dart';
import 'package:school/screens/theme_selection_screen.dart';
import 'package:school/services/auth_service.dart';
import 'package:school/services/role_service.dart';
import 'controllers/admin_details_screen.dart';
import 'controllers/theme_controller.dart';
import 'screens/driver_home_screen.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const SchoolBusApp());
}

class SchoolBusApp extends StatelessWidget {
  const SchoolBusApp({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.put(ThemeController());

    return Obx(() {
      final bool isDarkMode = themeController.isDarkMode.value;
      final Color colorPrimary = const Color(0xFF1565C0);
      final Color colorSecondary = const Color(0xFF00BFA6);

      return GetMaterialApp(
        title: 'School Bus Tracker',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: colorPrimary,
            primary: colorPrimary,
            secondary: colorSecondary,
            brightness: Brightness.light,
          ),
          useMaterial3: true,
          appBarTheme: const AppBarTheme(elevation: 0, centerTitle: true),
          floatingActionButtonTheme: const FloatingActionButtonThemeData(
            elevation: 6,
            shape: CircleBorder(),
          ),
          scaffoldBackgroundColor: const Color(0xFFF5F7FA),
          cardColor: Colors.white,
          dialogBackgroundColor: Colors.white,
        ),
        darkTheme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: colorPrimary,
            primary: colorPrimary,
            secondary: colorSecondary,
            brightness: Brightness.dark,
          ),
          useMaterial3: true,
          appBarTheme: AppBarTheme(
            elevation: 0,
            centerTitle: true,
            backgroundColor: Colors.grey[900],
          ),
          floatingActionButtonTheme: const FloatingActionButtonThemeData(
            elevation: 6,
            shape: CircleBorder(),
          ),
          scaffoldBackgroundColor: Colors.grey[900],
          cardColor: Colors.grey[800],
          dialogBackgroundColor: Colors.grey[800],
        ),
        themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
        debugShowCheckedModeBanner: false,
        home: const _SplashScreen(),
        getPages: [
          GetPage(name: '/theme', page: () => ThemeSelectionScreen()),
          GetPage(name: '/role', page: () => RoleSelectionScreen()),
          GetPage(name: '/login', page: () => LoginScreen()),
          GetPage(name: '/driverHome', page: () => DriverHomeScreen()),
          GetPage(name: '/maps', page: () => MapsScreen()),
          GetPage(name: '/mechanicHome', page: () => MechanicHomeScreen()),
          GetPage(name: '/admin', page: () => AdminRootScreen()),
          GetPage(name: '/adminDetails', page: () => AdminDashboardDetailScreen()),
          GetPage(name: '/adminHome', page: () => AdminDashboardScreen()),
          GetPage(name: '/adminBuses', page: () => AdminBusesScreen()),
          GetPage(name: '/adminDrivers', page: () => AdminDriversScreen()),
          GetPage(name: '/adminLive', page: () => AdminLiveMapScreen()),
          GetPage(name: '/adminReports', page: () => AdminReportsScreen()),
          GetPage(name: '/adminAlerts', page: () => AdminAlertsScreen()),
          GetPage(name: '/adminSettings', page: () => AdminSettingsScreen()),
          GetPage(name: '/mechanic', page: () => MechanicRootScreen()),
          GetPage(name: '/mechanicDashboard', page: () => MechanicDashboardScreen()),
          GetPage(name: '/mechanicTickets', page: () => MechanicTicketsScreen()),
          GetPage(name: '/mechanicLive', page: () => AdminLiveMapScreen()),
          GetPage(name: '/mechanicReports', page: () => MechanicReportsScreen()),
          GetPage(name: '/mechanicSettings', page: () => MechanicSettingsScreen()),
          GetPage(name: '/mechanicTicketDetail', page: () => MechanicTicketDetailScreen()),
        ],
      );
    });
  }
}

class _SplashScreen extends StatefulWidget {
  const _SplashScreen();

  @override
  State<_SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<_SplashScreen> {
  final ThemeController themeController = Get.find<ThemeController>();

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 1500), () async {
      if (!mounted) return;
      bool? value = await AuthService.isAuthenticated;
      if (value == true) {
        final role = await RoleService.role;
        log('appRole $role');
        if (role == AppRole.admin) {
          Get.offAllNamed('/admin');
        } else if (role == AppRole.driver) {
          Get.offAllNamed('/driverHome');
        } else if (role == AppRole.mechanic) {
          Get.offAllNamed('/mechanic');
        } else {
          Get.offAllNamed('/driverHome');
        }
      } else {
        Get.offAllNamed('/theme');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorPrimary = Theme.of(context).colorScheme.primary;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.directions_bus, size: 88, color: colorPrimary),
            const SizedBox(height: 12),
            Text(
              'School Bus Tracker',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: colorPrimary,
              ),
            ),
            const SizedBox(height: 16),
            const SizedBox(
              width: 140,
              child: LinearProgressIndicator(minHeight: 4),
            ),
          ],
        ),
      ),
    );
  }
}
