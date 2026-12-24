import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/forgot_password_controller.dart';
import 'package:multi_store/utils/common_text_form_field.dart';
import 'package:multi_store/utils/common_button.dart';
import 'package:multi_store/utils/colors/app_colors.dart';

class ForgotPasswordView extends GetView<ForgotPasswordController> {
  const ForgotPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfaceLight,
      body: SafeArea(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // Top Navigation Bar
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                TextButton.icon(
                                  onPressed: controller.goBack,
                                  icon: const Icon(Icons.arrow_back, color: AppColors.textDark, size: 20),
                                  label: const Text('Back to Sign In', style: TextStyle(color: AppColors.textDark, fontWeight: FontWeight.bold, fontSize: 15)),
                                  style: TextButton.styleFrom(padding: EdgeInsets.zero),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: AppColors.brandGreen.withValues(alpha: 0.2),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: const Text(
                                    'Account Recovery',
                                    style: TextStyle(
                                      color: AppColors.brandGreenDark,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 24),

                            // Top Pale Green Card
                            Container(
                              padding: const EdgeInsets.all(24),
                              decoration: BoxDecoration(
                                color: AppColors.cardBgLight,
                                borderRadius: BorderRadius.circular(24),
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
                                      child: Icon(Icons.restore, color: AppColors.surfaceLight, size: 26),
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  const Text(
                                    'Forgot your password?',
                                    style: TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.textDark,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  const Text(
                                    'Enter your registered email or UK mobile number and we\'ll send a 4-digit verification code.',
                                    style: TextStyle(fontSize: 13, color: AppColors.textMutedDark, height: 1.4),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 24),

                            // Tabs: Email vs UK Mobile
                            Container(
                              height: 48,
                              padding: const EdgeInsets.all(2),
                              decoration: BoxDecoration(
                                color: AppColors.cardBgLight,
                                borderRadius: BorderRadius.circular(30),
                                border: Border.all(color: AppColors.cardBorderLight),
                              ),
                              child: Obx(() => Row(
                                    children: [
                                      Expanded(
                                        child: GestureDetector(
                                          onTap: () => controller.switchTab(true),
                                          child: Container(
                                            decoration: BoxDecoration(
                                              color: controller.isEmailTab.value ? AppColors.brandGreen : Colors.transparent,
                                              borderRadius: BorderRadius.circular(30),
                                            ),
                                            alignment: Alignment.center,
                                            child: Text(
                                              'Email',
                                              style: TextStyle(
                                                color: controller.isEmailTab.value ? AppColors.surfaceLight : AppColors.brandGreenDark,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 14,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        child: GestureDetector(
                                          onTap: () => controller.switchTab(false),
                                          child: Container(
                                            decoration: BoxDecoration(
                                              color: !controller.isEmailTab.value ? AppColors.brandGreen : Colors.transparent,
                                              borderRadius: BorderRadius.circular(30),
                                            ),
                                            alignment: Alignment.center,
                                            child: Text(
                                              'UK Mobile (+44)',
                                              style: TextStyle(
                                                color: !controller.isEmailTab.value ? AppColors.surfaceLight : AppColors.brandGreenDark,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 14,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  )),
                            ),
                            const SizedBox(height: 20),

                            // Input Field Label
                            Obx(() => Text(
                                  controller.isEmailTab.value ? 'Email address' : 'UK mobile number',
                                  style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12, color: AppColors.brandGreenDark),
                                )),
                            const SizedBox(height: 6),
                            Obx(() => CommonTextFormField(
                                  controller: controller.inputController,
                                  label: '',
                                  hint: controller.isEmailTab.value ? 'oliver.bennett@example.co.uk' : '7700900123',
                                  prefixIcon: Icon(
                                    controller.isEmailTab.value ? Icons.email_outlined : Icons.phone_android_outlined,
                                    color: AppColors.brandGreen,
                                  ),
                                  keyboardType: controller.isEmailTab.value ? TextInputType.emailAddress : TextInputType.phone,
                                )),
                            const SizedBox(height: 24),

                            // Send 4-Digit Code Button using CommonButton
                            CommonButton(
                              text: 'Send 4-Digit Code',
                              onPressed: controller.sendOtp,
                              trailingIcon: Icons.arrow_forward,
                            ),
                          ],
                        ),

                        // Footer anchored at bottom
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const Divider(thickness: 1, color: AppColors.dividerLight),
                            const SizedBox(height: 16),
                            Center(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Text('Remembered your password? ', style: TextStyle(color: AppColors.textMutedDark, fontSize: 13)),
                                  GestureDetector(
                                    onTap: controller.goBack,
                                    child: const Text(
                                      'Sign in',
                                      style: TextStyle(color: AppColors.brandGreen, fontWeight: FontWeight.bold, fontSize: 13),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
