import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';

class LoginScreen extends StatelessWidget {
  final AuthController authController = Get.put(AuthController());

  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Define theme colors
    const primaryColor = Color(0xFF4299E1);
    const secondaryColor = Color(0xFF48BB78);
    const backgroundColor = Color(0xFFF5F7FA);
    const surfaceColor = Colors.white;
    const onPrimaryColor = Colors.white;
    const textPrimaryColor = Color(0xFF2D3748);
    const textSecondaryColor = Color(0xFF718096);
    const borderColor = Color(0xFFE2E8F0);
    const errorColor = Color(0xFFF56565);

    // Define text themes
    final headlineLarge = TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.bold,
      color: textPrimaryColor,
    );

    final headlineMedium = TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w600,
      color: textPrimaryColor,
    );

    final bodyMedium = TextStyle(
      fontSize: 16,
      color: textSecondaryColor,
    );

    final bodySmall = TextStyle(
      fontSize: 14,
      color: textSecondaryColor,
    );

    final buttonTextStyle = TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w600,
      color: onPrimaryColor,
    );

    final linkTextStyle = TextStyle(
      fontSize: 14,
      color: primaryColor,
      fontWeight: FontWeight.w600,
    );

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 80),

              // App Logo/Title
              Center(
                child: Column(
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: primaryColor,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: primaryColor.withOpacity(0.2),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.directions_bus,
                        size: 40,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Trip Manager',
                      style: headlineLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Driver Login Portal',
                      style: bodyMedium,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              // Welcome Text
              Text(
                'Welcome back,',
                style: headlineLarge,
              ),
              const SizedBox(height: 8),
              Text(
                'Sign in to continue to your account',
                style: bodyMedium,
              ),

              const SizedBox(height: 32),

              // Email Input
              TextField(
                controller: authController.emailController,
                decoration: InputDecoration(
                  labelText: 'Email Address',
                  labelStyle: bodySmall,
                  prefixIcon: Icon(Icons.email_outlined, color: textSecondaryColor),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: borderColor),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: borderColor),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: primaryColor),
                  ),
                  filled: true,
                  fillColor: surfaceColor,
                  contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                ),
                keyboardType: TextInputType.emailAddress,
                style: bodyMedium,
              ),

              const SizedBox(height: 20),

              // Password Input
              Obx(() => TextField(
                controller: authController.passwordController,
                decoration: InputDecoration(
                  labelText: 'Password',
                  labelStyle: bodySmall,
                  prefixIcon: Icon(Icons.lock_outline, color: textSecondaryColor),
                  suffixIcon: IconButton(
                    icon: Icon(
                      authController.isPasswordVisible.value
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      color: textSecondaryColor,
                    ),
                    onPressed: authController.togglePasswordVisibility,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: borderColor),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: borderColor),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: primaryColor),
                  ),
                  filled: true,
                  fillColor: surfaceColor,
                  contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                ),
                obscureText: !authController.isPasswordVisible.value,
                style: bodyMedium,
              )),

              const SizedBox(height: 16),

              // Remember Me & Forgot Password
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Obx(() => Row(
                    children: [
                      Theme(
                        data: ThemeData(
                          unselectedWidgetColor: borderColor,
                        ),
                        child: Checkbox(
                          value: authController.rememberMe.value,
                          onChanged: authController.toggleRememberMe,
                          activeColor: primaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),
                      Text(
                        'Remember me',
                        style: bodySmall,
                      ),
                    ],
                  )),
                  TextButton(
                    onPressed: authController.navigateToForgotPassword,
                    child: Text(
                      'Forgot Password?',
                      style: linkTextStyle,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Login Button
              Obx(() => SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: authController.isLoading.value ? null : authController.login,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: onPrimaryColor,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    disabledBackgroundColor: primaryColor.withOpacity(0.5),
                    elevation: 2,
                    shadowColor: primaryColor.withOpacity(0.3),
                  ),
                  child: authController.isLoading.value
                      ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation(Colors.white),
                    ),
                  )
                      : Text(
                    'Sign In',
                    style: buttonTextStyle,
                  ),
                ),
              )),

              const SizedBox(height: 24),

              // Divider
              Row(
                children: [
                  Expanded(
                    child: Divider(
                      color: borderColor,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'Or continue with',
                      style: bodySmall,
                    ),
                  ),
                  Expanded(
                    child: Divider(
                      color: borderColor,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Social Login Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Google Login
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Get.snackbar(
                          'Info',
                          'Google login coming soon',
                          snackPosition: SnackPosition.BOTTOM,
                          backgroundColor: surfaceColor,
                          colorText: textPrimaryColor,
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        side: BorderSide(color: borderColor),
                        foregroundColor: textPrimaryColor,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            'assets/images/google.png',
                            width: 20,
                            height: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Google',
                            style: bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(width: 16),

                  // Apple Login
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Get.snackbar(
                          'Info',
                          'Apple login coming soon',
                          snackPosition: SnackPosition.BOTTOM,
                          backgroundColor: surfaceColor,
                          colorText: textPrimaryColor,
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        side: BorderSide(color: borderColor),
                        foregroundColor: textPrimaryColor,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            'assets/images/apple.png',
                            width: 20,
                            height: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Apple',
                            style: bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // Sign Up Prompt
              Center(
                child: GestureDetector(
                  onTap: authController.navigateToSignUp,
                  child: RichText(
                    text: TextSpan(
                      text: "Don't have an account? ",
                      style: bodySmall,
                      children: [
                        TextSpan(
                          text: 'Sign up',
                          style: linkTextStyle,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}