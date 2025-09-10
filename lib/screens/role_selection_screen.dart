import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/role_service.dart';

class RoleSelectionScreen extends StatefulWidget {
  const RoleSelectionScreen({super.key});

  @override
  State<RoleSelectionScreen> createState() => _RoleSelectionScreenState();
}

class _RoleSelectionScreenState extends State<RoleSelectionScreen> {
  AppRole? _selected;

  @override
  void initState() {
    super.initState();
    setData();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: Theme.of(context).cardColor,
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: cs.primary,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(
                    Icons.manage_accounts,
                    color: Colors.white,
                    size: 40,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Select Account Type',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: cs.onSurface,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Choose how to continue',
                  style: TextStyle(
                    fontSize: 14,
                    color: cs.onSurface.withOpacity(0.7),
                  ),
                ),
                const SizedBox(height: 24),

                _roleTile(
                  context,
                  icon: Icons.directions_bus_filled_rounded,
                  title: 'Driver',
                  subtitle: 'Manage trips, stops and boarding',
                  role: AppRole.driver,
                  selected: _selected == AppRole.driver,
                  color: cs.primary,
                ),
                _roleTile(
                  context,
                  icon: Icons.build_circle_rounded,
                  title: 'Mechanic',
                  subtitle: 'Perform inspections and maintenance',
                  role: AppRole.mechanic,
                  selected: _selected == AppRole.mechanic,
                  color: const Color(0xFF48BB78),
                ),
                _roleTile(
                  context,
                  icon: Icons.admin_panel_settings_rounded,
                  title: 'Admin',
                  subtitle: 'Oversee reports and settings',
                  role: AppRole.admin,
                  selected: _selected == AppRole.admin,
                  color: cs.secondary,
                ),

                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _selected == null
                        ? null
                        : () {
                            RoleService.setRole(_selected!);
                            Get.toNamed('/login');
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: cs.primary,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Continue',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _roleTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required AppRole role,
    required bool selected,
    required Color color,
  }) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: selected ? color.withOpacity(0.15) : cs.surfaceVariant,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: selected ? color : cs.onSurfaceVariant),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: cs.onSurface,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(fontSize: 12, color: cs.onSurface.withOpacity(0.7)),
        ),
        trailing: selected
            ? Icon(Icons.check_circle, color: color)
            : Icon(Icons.radio_button_unchecked, color: cs.onSurfaceVariant),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        tileColor: selected
            ? color.withOpacity(0.08)
            : Theme.of(context).cardColor,
        onTap: () => setState(() => _selected = role),
      ),
    );
  }

  Future<void> setData() async {
    _selected = await RoleService.role;
  }
}

class LinearGradientBox extends BoxDecoration {
  LinearGradientBox(ColorScheme cs)
    : super(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [cs.primary.withOpacity(0.9), cs.secondary.withOpacity(0.8)],
        ),
      );
}
