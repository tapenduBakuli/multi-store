import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/login_controller.dart';
import 'package:multi_store/utils/common_text_form_field.dart';
import 'package:multi_store/utils/common_button.dart';
import 'package:multi_store/utils/colors/app_colors.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final emailFocusNode = FocusNode();
    emailFocusNode.addListener(() {
      controller.onEmailFocusChange(emailFocusNode.hasFocus);
    });

    return Scaffold(
      backgroundColor: AppColors.surfaceLight,
      body: SafeArea(
        child: Stack(
          children: [
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 500),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 10),
                      // Top Pale Green Card
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: AppColors.cardBgLight,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      width: 44,
                                      height: 44,
                                      decoration: BoxDecoration(
                                        color: AppColors.brandGreen,
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Center(
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(8),
                                          child: Image.asset(
                                            'assets/images/UK_Local_App_Icon.png',
                                            width: 32,
                                            height: 32,
                                            fit: BoxFit.contain,
                                            errorBuilder: (context, error, stackTrace) => const Icon(
                                              Icons.shopping_basket,
                                              color: AppColors.surfaceLight,
                                              size: 24,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'UK Local',
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 18,
                                            color: Colors.grey.shade900,
                                          ),
                                        ),
                                        Text(
                                          'Click & Collect',
                                          style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: AppColors.badgeBgOrange,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: const Text(
                                    'UK Stores',
                                    style: TextStyle(
                                      color: AppColors.badgeTextOrange,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: Image.network(
                                'https://images.unsplash.com/photo-1542838132-92c53300491e?w=600',
                                height: 160,
                                width: double.infinity,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) => Container(
                                  height: 160,
                                  width: double.infinity,
                                  color: AppColors.brandGreen.withValues(alpha: 0.1),
                                  child: const Center(
                                    child: Icon(Icons.shopping_cart, size: 50, color: AppColors.brandGreen),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            Obx(() => Text(
                                  controller.isShopkeeperMode.value ? 'Fresh essentials, sell in minutes' : 'Fresh essentials, ready in minutes',
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.grey.shade900,
                                  ),
                                )),
                            const SizedBox(height: 6),
                            Obx(() => Text(
                                  controller.isShopkeeperMode.value
                                      ? 'Sign in to sell groceries, drinks & earn extra money as rewards.'
                                      : 'Sign in to order groceries, drinks & local offers for fast in-store collection.',
                                  style: TextStyle(fontSize: 13, color: Colors.grey.shade600, height: 1.4),
                                )),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Email Field Label
                      const Text(
                        'Email or UK mobile',
                        style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12, color: AppColors.brandGreenDark),
                      ),
                      const SizedBox(height: 6),
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          CommonTextFormField(
                            controller: controller.emailController,
                            label: '',
                            hint: 'oliver.bennett@example.co.uk',
                            prefixIcon: const Icon(Icons.email_outlined, color: AppColors.brandGreen),
                            keyboardType: TextInputType.emailAddress,
                          ),
                          Positioned(
                            top: 62,
                            left: 0,
                            right: 0,
                            child: Obx(() => controller.showEmailSuggestions.value
                                ? Material(
                                    elevation: 16,
                                    borderRadius: BorderRadius.circular(12),
                                    color: Theme.of(context).cardColor,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        border: Border.all(color: AppColors.brandGreen, width: 1.5),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Text(
                                              'Saved Accounts (Tap to autofill)',
                                              style: TextStyle(fontSize: 12, color: AppColors.brandGreen, fontWeight: FontWeight.bold),
                                            ),
                                          ),
                                          const Divider(height: 1, color: AppColors.dividerLight),
                                          ...controller.savedAccounts.map((account) => ListTile(
                                                leading: const Icon(Icons.history, size: 18, color: AppColors.brandGreen),
                                                title: Text(account['email']!, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                                                subtitle: Text('Role: ${account['role']}', style: const TextStyle(fontSize: 11)),
                                                dense: true,
                                                onTap: () => controller.selectAccount(account),
                                              )),
                                        ],
                                      ),
                                    ),
                                  )
                                : const SizedBox.shrink()),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Password Field Label
                      const Text(
                        'Password',
                        style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12, color: AppColors.brandGreenDark),
                      ),
                      const SizedBox(height: 6),
                      CommonTextFormField(
                        controller: controller.passwordController,
                        label: '',
                        hint: '••••••••••••',
                        prefixIcon: const Icon(Icons.lock_outline, color: AppColors.brandGreen),
                        obscureText: true,
                      ),
                      const SizedBox(height: 8),

                      // Remember me & Forgot password
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              SizedBox(
                                height: 24,
                                width: 24,
                                child: Obx(() => Checkbox(
                                      value: controller.rememberMe.value,
                                      onChanged: (val) => controller.rememberMe.value = val ?? false,
                                      activeColor: AppColors.brandGreen,
                                    )),
                              ),
                              const SizedBox(width: 8),
                              const Text('Remember me', style: TextStyle(fontSize: 13)),
                            ],
                          ),
                          TextButton(
                            onPressed: controller.forgotPassword,
                            child: const Text(
                              'Forgot password?',
                              style: TextStyle(color: Color(0xFFDC2626), fontWeight: FontWeight.bold, fontSize: 13),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Sign In Button using CommonButton
                      Obx(() => CommonButton(
                            text: controller.isShopkeeperMode.value ? 'Sign in as Shopkeeper' : 'Sign In as Customer',
                            onPressed: controller.login,
                            trailingIcon: Icons.arrow_forward,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          )),
                      const SizedBox(height: 16),

                      // Create account link
                      Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text('New to UK Local? ', style: TextStyle(color: AppColors.textMuted, fontSize: 13)),
                            GestureDetector(
                              onTap: controller.goToRegister,
                              child: const Text(
                                'Create account',
                                style: TextStyle(color: AppColors.brandGreen, fontWeight: FontWeight.bold, fontSize: 13),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Divider(thickness: 1, color: AppColors.dividerLight),
                      const SizedBox(height: 16),

                      // Store Partner Access / User Access Section
                      Center(
                        child: Obx(() => Text(
                              controller.isShopkeeperMode.value ? 'USER ACCESS' : 'STORE PARTNER ACCESS',
                              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.2, color: AppColors.textMuted),
                            )),
                      ),
                      const SizedBox(height: 12),
                      OutlinedButton.icon(
                        onPressed: controller.toggleMode,
                        icon: const Icon(Icons.storefront, color: AppColors.shopkeeperText),
                        label: Obx(() => Text(
                              controller.isShopkeeperMode.value ? 'Open User Mode' : 'Open Shopkeeper Mode',
                              style: const TextStyle(color: AppColors.shopkeeperText, fontSize: 15),
                            )),
                        style: OutlinedButton.styleFrom(
                          backgroundColor: AppColors.shopkeeperBg,
                          side: BorderSide(color: AppColors.shopkeeperBorder.withValues(alpha: 0.2), width: 1.0),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Global Screen-Level Overlay Stack for Saved Accounts Suggestions
            Obx(() => controller.showEmailSuggestions.value
                ? Stack(
                    children: [
                      ModalBarrier(
                        color: Colors.black.withValues(alpha: 0.15),
                        dismissible: true,
                      ),
                      Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 502),
                          child: Align(
                            alignment: const Alignment(0.0, -0.1),
                            child: Material(
                              elevation: 24,
                              borderRadius: BorderRadius.circular(12),
                              color: Theme.of(context).cardColor,
                              child: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  border: Border.all(color: AppColors.brandGreen, width: 2),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            'Saved Accounts (Tap to autofill)',
                                            style: TextStyle(fontSize: 12, color: AppColors.brandGreen, fontWeight: FontWeight.bold),
                                          ),
                                          IconButton(
                                            icon: const Icon(Icons.close, size: 18),
                                            onPressed: () => controller.showEmailSuggestions.value = false,
                                            padding: EdgeInsets.zero,
                                            constraints: const BoxConstraints(),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const Divider(height: 1, color: AppColors.dividerLight),
                                    ...controller.savedAccounts.map((account) => ListTile(
                                          leading: const Icon(Icons.history, size: 20, color: AppColors.brandGreen),
                                          title: Text(account['email']!, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                                          subtitle: Text('Role: ${account['role']}', style: const TextStyle(fontSize: 11)),
                                          dense: true,
                                          onTap: () => controller.selectAccount(account),
                                        )),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                : const SizedBox.shrink()),
          ],
        ),
      ),
    );
  }
}
