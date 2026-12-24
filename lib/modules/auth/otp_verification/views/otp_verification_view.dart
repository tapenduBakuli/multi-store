import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/otp_verification_controller.dart';
import 'package:multi_store/utils/colors/app_colors.dart';
import 'package:multi_store/utils/common_button.dart';
import 'package:multi_store/utils/common_text_form_field.dart';

class OtpVerificationView extends GetView<OtpVerificationController> {
  const OtpVerificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfaceLight,
      body: SafeArea(
        child: Center(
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
                                    onPressed: controller.changeDestination,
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
                                      '2-Step Security',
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
                                        child: Icon(Icons.verified_user, color: AppColors.surfaceLight, size: 26),
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    const Text(
                                      'Enter verification code',
                                      style: TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.textDark,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      'We\'ve sent a 4-digit OTP code to\n${controller.destination}',
                                      style: const TextStyle(fontSize: 13, color: AppColors.textMutedDark, height: 1.4),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 24),

                              // 4-digit OTP code label
                              const Text(
                                '4-digit OTP code',
                                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12, color: AppColors.brandGreenDark),
                              ),
                              const SizedBox(height: 12),

                              // 4 OTP Boxes using CommonTextFormField
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: List.generate(4, (index) {
                                  return SizedBox(
                                    width: 60,
                                    height: 60,
                                    child: CommonTextFormField(
                                      controller: controller.otpControllers[index],
                                      focusNode: controller.focusNodes[index],
                                      keyboardType: TextInputType.number,
                                      textAlign: TextAlign.center,
                                      maxLength: 1,
                                      label: '',
                                      hint: '',
                                      contentPadding: const EdgeInsets.symmetric(vertical: 18),
                                      isDense: false,
                                      onChanged: (val) {
                                        controller.otpControllers[index].text = val;
                                        controller.onDigitChanged(index, val);
                                      },
                                    ),
                                  );
                                }),
                              ),
                              const SizedBox(height: 16),

                              // Timer & Resend code
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Obx(() => Text(
                                        'Code expires in 00:${controller.timerSeconds.value.toString().padLeft(2, '0')}',
                                        style: const TextStyle(fontSize: 13, color: AppColors.textMutedDark),
                                      )),
                                  TextButton(
                                    onPressed: controller.resendCode,
                                    child: const Text(
                                      'Resend code',
                                      style: TextStyle(color: AppColors.errorRed, fontWeight: FontWeight.bold, fontSize: 13),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 24),

                              // Verify & Continue Button using CommonButton
                              CommonButton(
                                text: 'Verify & Continue',
                                onPressed: controller.verifyOtp,
                                trailingIcon: Icons.check_circle_outline,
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
                                    const Text('Wrong email or number? ', style: TextStyle(color: AppColors.textMutedDark, fontSize: 13)),
                                    GestureDetector(
                                      onTap: controller.changeDestination,
                                      child: const Text(
                                        'Change destination',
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
      ),
    );
  }
}
