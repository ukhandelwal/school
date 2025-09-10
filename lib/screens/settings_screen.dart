import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/settings_controller.dart';

class SettingsScreen extends StatelessWidget {
  SettingsScreen({super.key});

  final SettingsController settingsController = Get.put(SettingsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        title: const Text(
          'Settings',
          style: TextStyle(
            color: Color(0xFF2D3748),
            fontWeight: FontWeight.w700,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(
              Icons.notifications_none,
              color: Color(0xFF718096),
            ),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Section
            _buildProfileSection(),
            const SizedBox(height: 24),

            // App Preferences
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.0),
              child: Text(
                'APP PREFERENCES',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF718096),
                  letterSpacing: 0.5,
                ),
              ),
            ),
            const SizedBox(height: 8),
            _buildPreferencesCard(),
            const SizedBox(height: 24),

            // Account Settings
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.0),
              child: Text(
                'ACCOUNT SETTINGS',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF718096),
                  letterSpacing: 0.5,
                ),
              ),
            ),
            const SizedBox(height: 8),
            _buildAccountCard(),
            const SizedBox(height: 24),

            // Support & About
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.0),
              child: Text(
                'SUPPORT & ABOUT',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF718096),
                  letterSpacing: 0.5,
                ),
              ),
            ),
            const SizedBox(height: 8),
            _buildSupportCard(),
            const SizedBox(height: 24),

            // App Version
            Center(
              child: Text(
                'Version ${settingsController.appVersion} • Build ${settingsController.buildNumber}',
                style: const TextStyle(fontSize: 12, color: Color(0xFFA0AEC0)),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.blue[50],
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFFEBF8FF), Color(0xFFBEE3F8)],
              ),
            ),
            child: const Icon(Icons.person, size: 32, color: Color(0xFF3182CE)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Obx(
                  () => Text(
                    settingsController.userName.value,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF2D3748),
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Obx(
                  () => Text(
                    settingsController.userRole.value,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF4299E1),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Obx(
                  () => Text(
                    'ID: ${settingsController.userId.value}',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF718096),
                    ),
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFFEBF8FF),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.edit, size: 20, color: Color(0xFF4299E1)),
            ),
            onPressed: () => settingsController.showComingSoon('Edit Profile'),
          ),
        ],
      ),
    );
  }

  Widget _buildPreferencesCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Obx(
            () => _buildSettingsSwitch(
              icon: Icons.notifications_active,
              title: 'Push Notifications',
              subtitle: 'Receive trip updates and alerts',
              value: settingsController.notificationsEnabled.value,
              onChanged: settingsController.toggleNotifications,
            ),
          ),
          const Divider(height: 1, color: Color(0xFFE2E8F0), indent: 16),
          Obx(
            () => _buildSettingsSwitch(
              icon: Icons.location_on,
              title: 'Location Services',
              subtitle: 'Enable GPS for route tracking',
              value: settingsController.locationEnabled.value,
              onChanged: settingsController.toggleLocation,
            ),
          ),
          const Divider(height: 1, color: Color(0xFFE2E8F0), indent: 16),
          Obx(
            () => _buildSettingsSwitch(
              icon: Icons.dark_mode,
              title: 'Dark Mode',
              subtitle: 'Switch to dark theme',
              value: settingsController.darkModeEnabled.value,
              onChanged: settingsController.toggleDarkMode,
            ),
          ),
          const Divider(height: 1, color: Color(0xFFE2E8F0), indent: 16),
          Obx(
            () => _buildSettingsSwitch(
              icon: Icons.play_arrow_rounded,
              title: 'Auto Start Trips',
              subtitle: 'Automatically begin trips at scheduled time',
              value: settingsController.autoStartTrips.value,
              onChanged: settingsController.toggleAutoStart,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccountCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildSettingsItem(
            icon: Icons.person_outline,
            title: 'Edit Profile',
            subtitle: 'Update your personal information',
            onTap: () => settingsController.showComingSoon('Edit Profile'),
          ),
          const Divider(height: 1, color: Color(0xFFE2E8F0), indent: 16),
          _buildSettingsItem(
            icon: Icons.security,
            title: 'Privacy & Security',
            subtitle: 'Manage your privacy settings',
            onTap: () =>
                settingsController.showComingSoon('Privacy & Security'),
          ),
          const Divider(height: 1, color: Color(0xFFE2E8F0), indent: 16),
          _buildSettingsItem(
            icon: Icons.notifications_active,
            title: 'Notification Preferences',
            subtitle: 'Customize notification types',
            onTap: () =>
                settingsController.showComingSoon('Notification Preferences'),
          ),
        ],
      ),
    );
  }

  Widget _buildSupportCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildSettingsItem(
            icon: Icons.help_outline,
            title: 'Help & Support',
            subtitle: 'Get help with the app',
            onTap: () => settingsController.showComingSoon('Help & Support'),
          ),
          const Divider(height: 1, color: Color(0xFFE2E8F0), indent: 16),
          _buildSettingsItem(
            icon: Icons.description,
            title: 'Terms of Service',
            subtitle: 'View our terms and conditions',
            onTap: () => settingsController.showComingSoon('Terms of Service'),
          ),
          const Divider(height: 1, color: Color(0xFFE2E8F0), indent: 16),
          _buildSettingsItem(
            icon: Icons.info_outline,
            title: 'About App',
            subtitle: 'View app information and version',
            onTap: settingsController.showAppInfo,
          ),
          const Divider(height: 1, color: Color(0xFFE2E8F0), indent: 16),
          _buildSettingsItem(
            icon: Icons.exit_to_app,
            title: 'Logout',
            subtitle: 'Sign out of your account',
            onTap: settingsController.logout,
            isLogout: true,
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required Function() onTap,
    bool isLogout = false,
  }) {
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: isLogout ? const Color(0xFFFFF5F5) : const Color(0xFFEBF8FF),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(
          icon,
          color: isLogout ? const Color(0xFFF56565) : const Color(0xFF4299E1),
          size: 20,
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: isLogout ? const Color(0xFFF56565) : const Color(0xFF2D3748),
        ),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(fontSize: 12, color: Color(0xFF718096)),
      ),
      trailing: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: const Color(0xFFF7FAFC),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          Icons.chevron_right,
          color: isLogout ? const Color(0xFFF56565) : const Color(0xFFA0AEC0),
          size: 20,
        ),
      ),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    );
  }

  Widget _buildSettingsSwitch({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool) onChanged,
  }) {
    return SwitchListTile(
      secondary: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: const Color(0xFFEBF8FF),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: const Color(0xFF4299E1), size: 20),
      ),
      title: Text(
        title,
        style: const TextStyle(
          color: Color(0xFF2D3748),
          fontWeight: FontWeight.w500,
        ),
      ),
      value: value,
      onChanged: onChanged,
      activeColor: const Color(0xFF4299E1),
    );
  }
}
