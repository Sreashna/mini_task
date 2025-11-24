import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/login_controller.dart';
import '../routes/app_routes.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final LoginController c = Get.put(LoginController());
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildHeader(textTheme),
                const SizedBox(height: 40),
                _buildMobileInput(c, textTheme),
                const SizedBox(height: 16),
                _buildSendOtpButton(c),
                const SizedBox(height: 30),
                _buildOtpInput(c, textTheme),
                const SizedBox(height: 20),
                _buildLoginButton(c),
                const SizedBox(height: 24),
                _buildSkipButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(TextTheme textTheme) {
    return Column(
      children: [
        const Icon(Icons.lock_open_rounded, size: 60, color: Colors.blueAccent),
        const SizedBox(height: 16),
        Text('Welcome Back!', style: textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Text('Login to access your account', style: textTheme.titleMedium?.copyWith(color: Colors.grey.shade600)),
      ],
    );
  }

  Widget _buildMobileInput(LoginController c, TextTheme textTheme) {
    return TextField(
      controller: c.mobileController,
      keyboardType: TextInputType.phone,
      maxLength: 10,
      style: textTheme.bodyLarge,
      decoration: const InputDecoration(
        labelText: 'Mobile Number',
        prefixIcon: Icon(Icons.phone_android_rounded),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        counterText: "",
      ),
    );
  }

  Widget _buildSendOtpButton(LoginController c) {
    return Obx(() => FilledButton(
      style: FilledButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      onPressed: c.isOtpSending.value ? null : c.sendOtp,
      child: c.isOtpSending.value
          ? const SizedBox(
        height: 20,
        width: 20,
        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
      )
          : const Text('Send OTP', style: TextStyle(fontSize: 16)),
    ));
  }

  Widget _buildOtpInput(LoginController c, TextTheme textTheme) {
    return Obx(() => TextField(
      controller: c.otpController,
      maxLength: 4,
      keyboardType: TextInputType.number,
      enabled: c.isOtpEnabled.value,
      textAlign: TextAlign.center,
      style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
      decoration: InputDecoration(
        labelText: 'Enter OTP',
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        filled: !c.isOtpEnabled.value,
        fillColor: Colors.grey.shade100,
        counterText: "",
      ),
    ));
  }

  Widget _buildLoginButton(LoginController c) {
    return Obx(() => FilledButton.tonal(
      style: FilledButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      onPressed: c.isOtpEnabled.value && !c.isLoggingIn.value ? c.login : null,
      child: c.isLoggingIn.value
          ? const SizedBox(
        height: 20,
        width: 20,
        child: CircularProgressIndicator(strokeWidth: 2),
      )
          : const Text('Login', style: TextStyle(fontSize: 16)),
    ));
  }

  Widget _buildSkipButton() {
    return Center(
      child: TextButton(
        onPressed: () {
          Get.toNamed(AppRoutes.posts);
        },
        child: const Text('Skip for now (dev)'),
      ),
    );
  }
}