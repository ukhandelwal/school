import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/mechanic_settings_controller.dart';
import '../controllers/theme_controller.dart';

class MechanicSettingsScreen extends StatelessWidget {
  MechanicSettingsScreen({super.key});
  final MechanicSettingsController c = Get.put(MechanicSettingsController());

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      backgroundColor: cs.surfaceContainerHighest,
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _profileCard(),
          const SizedBox(height: 24),
          _label('APP PREFERENCES'),
          const SizedBox(height: 8),
          _switchTile(Icons.notifications_active, 'Push Notifications', 'Receive ticket updates', c.notifications, c.toggleNotifications),
          _divider(),
          _switchTile(Icons.camera_alt_outlined, 'Allow Camera', 'Enable camera for scan & photos', c.allowCamera, c.toggleCamera),
          _divider(),
          _switchTile(Icons.dark_mode, 'Dark Mode', 'Switch theme', c.darkMode, c.toggleDark),
          _divider(),
          _switchTile(Icons.sync, 'Auto Sync', 'Sync updates in background', c.autoSync, c.toggleAutoSync),
          const SizedBox(height: 24),
          // _label('BRAND COLOR'),
          // const SizedBox(height: 8),
          // _brandRow(),
          // const SizedBox(height: 24),
          _label('ACCOUNT'),
          const SizedBox(height: 8),
          _navTile(Icons.password, 'Change Password', 'Update account password', () => Get.snackbar('Change Password', 'Coming soon')),
          _divider(),
          _logoutTile(),
        ],
      ),
    );
  }

  Widget _profileCard() {
    final cs = Get.context!.theme.colorScheme;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: cs.surface, borderRadius: BorderRadius.circular(16), boxShadow: [
        BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4)),
      ]),
      child: Row(
        children: [
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(shape: BoxShape.circle, color: cs.primary.withOpacity(0.12)),
            child: Icon(Icons.person, size: 32, color: cs.primary),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Obx(() => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(c.userName.value, style: Get.context!.theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                Text(c.userRole.value, style: Get.context!.theme.textTheme.bodyMedium?.copyWith(color: cs.primary, fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Text('ID: ${c.userId.value}', style: Get.context!.theme.textTheme.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
              ],
            )),
          ),
          IconButton(
            onPressed: () => Get.snackbar('Edit Profile', 'Coming soon'),
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: cs.primary.withOpacity(0.12), borderRadius: BorderRadius.circular(8)),
              child: Icon(Icons.edit, color: cs.primary),
            ),
          ),
        ],
      ),
    );
  }

  Widget _switchTile(IconData icon, String title, String subtitle, RxBool value, Function(bool) onChanged) {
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
        value: value.value,
        onChanged: onChanged,
        activeColor: cs.primary,
      );
    });
  }

  // Widget _brandRow() {
  //   final theme = Get.find<ThemeController>();
  //   final swatches = const [0xFF1565C0, 0xFF00BFA6, 0xFF7C3AED, 0xFFEF4444, 0xFF10B981, 0xFFF59E0B];
  //   return Wrap(
  //     spacing: 8,
  //     runSpacing: 8,
  //     children: swatches
  //         .map((v) => GestureDetector(
  //       onTap: () => theme.setCustomSeed(Color(v)),
  //       child: Container(
  //         width: 36,
  //         height: 36,
  //         decoration: BoxDecoration(color: Color(v), shape: BoxShape.circle, border: Border.all(color: Colors.black12)),
  //       ),
  //     ))
  //         .toList(),
  //   );
  // }

  Widget _divider() => const Divider(height: 1, indent: 16);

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
    );
  }

  Widget _logoutTile() {
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: const BoxDecoration(color: Color(0xFFFFF5F5), borderRadius: BorderRadius.all(Radius.circular(10))),
        child: const Icon(Icons.exit_to_app, color: Color(0xFFF56565), size: 20),
      ),
      title: const Text('Logout', style: TextStyle(fontWeight: FontWeight.w700, color: Color(0xFFF56565))),
      subtitle: const Text('Sign out of your account'),
      trailing: const Icon(Icons.chevron_right, color: Color(0xFFF56565)),
      onTap: () => c.logout(),
    );
  }

  Widget _label(String t) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 8.0),
    child: Text(t, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, letterSpacing: 0.6)),
  );
}
