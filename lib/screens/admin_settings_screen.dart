import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/admin_settings_controller.dart';
import '../controllers/theme_controller.dart';

class AdminSettingsScreen extends StatelessWidget {
  AdminSettingsScreen({super.key});
  final AdminSettingsController c = Get.put(AdminSettingsController());

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: cs.surfaceContainerHighest,
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Profile
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: cs.surface,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))],
            ),
            child: Row(
              children: [
                Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: cs.primary.withOpacity(0.12),
                    gradient: LinearGradient(
                      colors: [cs.primary.withOpacity(0.12), cs.secondary.withOpacity(0.12)],
                    ),
                  ),
                  child: Icon(Icons.person, size: 32, color: cs.primary),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Obx(() => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(c.userName.value, style: text.titleLarge?.copyWith(fontWeight: FontWeight.w800, color: cs.onSurface)),
                      const SizedBox(height: 4),
                      Text(c.userRole.value, style: text.bodyMedium?.copyWith(color: cs.primary, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 4),
                      Text('ID: ${c.userId.value}', style: text.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                    ],
                  )),
                ),
                IconButton(
                  onPressed: () => c.showComingSoon('Edit Profile'),
                  icon: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(color: cs.primary.withOpacity(0.12), borderRadius: BorderRadius.circular(8)),
                    child: Icon(Icons.edit, color: cs.primary),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          _sectionLabel('APP PREFERENCES'),
          const SizedBox(height: 8),
          _switchTile(
            icon: Icons.notifications_active,
            title: 'Push Notifications',
            subtitle: 'Receive live operations updates',
            valueListenable: c.notifications,
            onChanged: c.toggleNotifications,
          ),
          _divider(),
          _switchTile(
            icon: Icons.location_on,
            title: 'Location Services',
            subtitle: 'Enable GPS for live tracking maps',
            valueListenable: c.location,
            onChanged: c.toggleLocation,
          ),
          _divider(),
          _switchTile(
            icon: Icons.dark_mode,
            title: 'Dark Mode',
            subtitle: 'Switch between light and dark theme',
            valueListenable: c.darkMode,
            onChanged: c.toggleDark,
          ),
          _divider(),
          _switchTile(
            icon: Icons.refresh,
            title: 'Auto Refresh',
            subtitle: 'Refresh live data periodically',
            valueListenable: c.autoRefresh,
            onChanged: c.toggleAutoRefresh,
          ),

          const SizedBox(height: 24),
          //
          // _sectionLabel('THEME & BRANDING'),
          // const SizedBox(height: 8),
          // _colorRow(),
          // const SizedBox(height: 24),

          _sectionLabel('SUPPORT & ABOUT'),
          const SizedBox(height: 8),
          _navTile(Icons.help_outline, 'Help & Support', 'Get help with admin features', () => c.showComingSoon('Help & Support')),
          _divider(),
          _navTile(Icons.description, 'Terms of Service', 'View terms and conditions', () => c.showComingSoon('Terms of Service')),
          _divider(),
          _navTile(Icons.info_outline, 'About App', 'Version info and acknowledgments', () => c.showComingSoon('About App')),

          const SizedBox(height: 24),

          _logoutTile(() => c.logout()),
          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Widget _sectionLabel(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Text(
        text,
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, letterSpacing: 0.6),
      ),
    );
  }

  Widget _divider() => const Divider(height: 1, thickness: 1, indent: 16);

  Widget _switchTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required RxBool valueListenable,
    required Function(bool) onChanged,
  }) {
    final cs = Get.context!.theme.colorScheme;
    return Obx(() {
      return SwitchListTile(
        secondary: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(color: cs.primary.withOpacity(0.12), borderRadius: BorderRadius.circular(10)),
          child: Icon(icon, color: cs.primary, size: 20),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(subtitle, style: TextStyle(color: cs.onSurfaceVariant)),
        value: valueListenable.value,
        onChanged: onChanged,
        activeColor: cs.primary,
      );
    });
  }

  Widget _navTile(IconData icon, String title, String subtitle, VoidCallback onTap) {
    final cs = Get.context!.theme.colorScheme;
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(color: cs.primary.withOpacity(0.12), borderRadius: BorderRadius.circular(10)),
        child: Icon(icon, color: cs.primary, size: 20),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(subtitle, style: TextStyle(color: cs.onSurfaceVariant)),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
    );
  }

  Widget _logoutTile(VoidCallback onTap) {
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(color: const Color(0xFFFFF5F5), borderRadius: BorderRadius.circular(10)),
        child: const Icon(Icons.exit_to_app, color: Color(0xFFF56565), size: 20),
      ),
      title: const Text('Logout', style: TextStyle(fontWeight: FontWeight.w700, color: Color(0xFFF56565))),
      subtitle: const Text('Sign out of your admin account'),
      trailing: const Icon(Icons.chevron_right, color: Color(0xFFF56565)),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
    );
  }

  // Widget _colorRow() {
  //   final theme = Get.find<ThemeController>();
  //   final swatches = const [
  //     0xFF1565C0, // Blue
  //     0xFF00BFA6, // Teal
  //     0xFF7C3AED, // Purple
  //     0xFFEF4444, // Red
  //     0xFF10B981, // Emerald
  //     0xFFF59E0B, // Amber
  //   ];
  //   return Wrap(
  //     spacing: 8,
  //     runSpacing: 8,
  //     children: swatches
  //         .map((cval) => GestureDetector(
  //       onTap: () => {},
  //       child: Container(
  //         width: 36,
  //         height: 36,
  //         decoration: BoxDecoration(
  //           color: Color(cval),
  //           shape: BoxShape.circle,
  //           border: Border.all(color: Colors.black12),
  //           boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 2))],
  //         ),
  //       ),
  //     ))
  //         .toList(),
  //   );
  // }
}
