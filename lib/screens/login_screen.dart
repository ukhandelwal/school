import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';

class LoginScreen extends StatelessWidget {
  final AuthController authController = Get.put(AuthController());
  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final textTheme = theme.textTheme;

    return Scaffold(
      backgroundColor: cs.surfaceContainerHighest,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 36),
              // App branding
              Center(
                child: Column(
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: cs.primary,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: cs.primary.withOpacity(0.25),
                            blurRadius: 16,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Icon(Icons.directions_bus, size: 40, color: cs.onPrimary),
                    ),
                    const SizedBox(height: 16),
                    Text('Trip Manager',
                        style: textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: cs.onSurface,
                        )),
                    const SizedBox(height: 6),
                    Text(
                      'Driver Login Portal',
                      style: textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 36),

              Text('Welcome back,',
                  style: textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: cs.onSurface,
                  )),
              const SizedBox(height: 8),
              Text(
                'Sign in to continue to your account',
                style: textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
              ),

              const SizedBox(height: 28),

              // Email
              TextField(
                controller: authController.emailController,
                keyboardType: TextInputType.emailAddress,
                style: textTheme.bodyMedium?.copyWith(color: cs.onSurface),
                decoration: InputDecoration(
                  labelText: 'Email Address',
                  labelStyle: textTheme.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                  prefixIcon: Icon(Icons.email_outlined, color: cs.onSurfaceVariant),
                  filled: true,
                  fillColor: cs.surface,
                  contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: cs.outlineVariant),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: cs.outlineVariant),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: cs.primary, width: 1.6),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Password
              Obx(() => TextField(
                controller: authController.passwordController,
                obscureText: !authController.isPasswordVisible.value,
                style: textTheme.bodyMedium?.copyWith(color: cs.onSurface),
                decoration: InputDecoration(
                  labelText: 'Password',
                  labelStyle: textTheme.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                  prefixIcon: Icon(Icons.lock_outline, color: cs.onSurfaceVariant),
                  suffixIcon: IconButton(
                    icon: Icon(
                      authController.isPasswordVisible.value
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      color: cs.onSurfaceVariant,
                    ),
                    onPressed: authController.togglePasswordVisibility,
                  ),
                  helperText: 'Use at least 8 characters',
                  helperStyle: textTheme.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                  filled: true,
                  fillColor: cs.surface,
                  contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: cs.outlineVariant),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: cs.outlineVariant),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: cs.primary, width: 1.6),
                  ),
                ),
              )),

              const SizedBox(height: 12),

              // Remember + Forgot
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Obx(() => Row(
                    children: [
                      Theme(
                        data: Theme.of(context).copyWith(
                          checkboxTheme: CheckboxThemeData(
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                            side: BorderSide(color: cs.outlineVariant),
                            fillColor: WidgetStateProperty.resolveWith(
                                  (states) => states.contains(WidgetState.selected) ? cs.primary : cs.surface,
                            ),
                            checkColor: WidgetStatePropertyAll(cs.onPrimary),
                          ),
                        ),
                        child: Checkbox(
                          value: authController.rememberMe.value,
                          onChanged: authController.toggleRememberMe,
                        ),
                      ),
                      Text('Remember me',
                          style: textTheme.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                    ],
                  )),
                  TextButton(
                    onPressed: authController.navigateToForgotPassword,
                    child: Text('Forgot Password?',
                        style: textTheme.bodySmall?.copyWith(
                          color: cs.primary,
                          fontWeight: FontWeight.w600,
                        )),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Sign in
              Obx(() => SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: authController.isLoading.value ? null : authController.login,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: cs.primary,
                    foregroundColor: cs.onPrimary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    disabledBackgroundColor: cs.primary.withOpacity(0.5),
                    elevation: 2,
                    shadowColor: cs.primary.withOpacity(0.3),
                  ),
                  child: authController.isLoading.value
                      ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2, valueColor: AlwaysStoppedAnimation(Colors.white)),
                  )
                      : Text(
                    'Sign In',
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: cs.onPrimary,
                    ),
                  ),
                ),
              )),

              const SizedBox(height: 24),

              // Divider
              Row(
                children: [
                  Expanded(child: Divider(color: cs.outlineVariant)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text('Or continue with',
                        style: textTheme.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                  ),
                  Expanded(child: Divider(color: cs.outlineVariant)),
                ],
              ),

              const SizedBox(height: 16),

              // Social buttons
              Row(
                children: [
                  Expanded(child: _OutlinedSocialButton(iconAsset: 'assets/images/google.png', label: 'Google', onTap: () {
                    Get.snackbar('Info', 'Google login coming soon',
                        snackPosition: SnackPosition.BOTTOM,
                        backgroundColor: cs.surface,
                        colorText: cs.onSurface);
                  })),
                  const SizedBox(width: 12),
                  Expanded(child: _OutlinedSocialButton(iconAsset: 'assets/images/apple.png', label: 'Apple', onTap: () {
                    Get.snackbar('Info', 'Apple login coming soon',
                        snackPosition: SnackPosition.BOTTOM,
                        backgroundColor: cs.surface,
                        colorText: cs.onSurface);
                  })),
                ],
              ),

              const SizedBox(height: 28),

              // Sign up
              Center(
                child: GestureDetector(
                  onTap: authController.navigateToSignUp,
                  child: RichText(
                    text: TextSpan(
                      text: "Don't have an account? ",
                      style: textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
                      children: [
                        TextSpan(
                          text: 'Sign up',
                          style: textTheme.bodyMedium?.copyWith(
                            color: cs.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _OutlinedSocialButton extends StatelessWidget {
  final String iconAsset;
  final String label;
  final VoidCallback onTap;
  const _OutlinedSocialButton({required this.iconAsset, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        side: BorderSide(color: cs.outlineVariant, width: 1.2),
        foregroundColor: cs.onSurface,
        backgroundColor: cs.surface,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(iconAsset, width: 20, height: 20),
          const SizedBox(width: 8),
          Text(label, style: textTheme.bodyMedium?.copyWith(color: cs.onSurface)),
        ],
      ),
    );
  }
}
