import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/reset_password_controller.dart';
import 'package:multi_store/utils/common_text_form_field.dart';
import 'package:multi_store/utils/colors/app_colors.dart';

class ResetPasswordView extends GetView<ResetPasswordController> {
  const ResetPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfaceLight,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton.icon(
                        onPressed: controller.goBack,
                        icon: const Icon(Icons.arrow_back, color: AppColors.textDark, size: 20),
                        label: const Text('Back', style: TextStyle(color: AppColors.textDark, fontWeight: FontWeight.bold, fontSize: 15)),
                        style: TextButton.styleFrom(padding: EdgeInsets.zero),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppColors.badgeBgOrange,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'Secure Reset',
                          style: TextStyle(
                            color: AppColors.badgeTextOrange,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: AppColors.cardBgLight,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: AppColors.cardBorderLight),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: AppColors.brandGreen,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Center(
                            child: Icon(Icons.lock_reset, color: AppColors.surfaceLight, size: 26),
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Set new password',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textDark,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Your identity has been verified. Enter a secure new password for your account.',
                          style: TextStyle(fontSize: 13, color: AppColors.textMutedDark, height: 1.4),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text('New password', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12, color: AppColors.brandGreenDark)),
                  const SizedBox(height: 6),
                  CommonTextFormField(
                    controller: controller.newPasswordController,
                    label: '',
                    hint: '••••••••••••',
                    prefixIcon: const Icon(Icons.lock_outline, color: AppColors.brandGreen),
                    obscureText: true,
                  ),
                  const SizedBox(height: 16),
                  const Text('Confirm new password', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12, color: AppColors.brandGreenDark)),
                  const SizedBox(height: 6),
                  CommonTextFormField(
                    controller: controller.confirmPasswordController,
                    label: '',
                    hint: '••••••••••••',
                    prefixIcon: const Icon(Icons.lock_outline, color: AppColors.brandGreen),
                    obscureText: true,
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: controller.updatePassword,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.brandGreen,
                      foregroundColor: AppColors.surfaceLight,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      elevation: 1,
                      shadowColor: Colors.black.withValues(alpha: 0.1),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Update Password & Sign In', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        SizedBox(width: 8),
                        Icon(Icons.arrow_forward, size: 18),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
