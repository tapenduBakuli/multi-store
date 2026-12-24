import 'dart:io';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/register_controller.dart';
import 'package:multi_store/utils/common_text_form_field.dart';

class RegisterView extends GetView<RegisterController> {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 550),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Top Navigation Bar
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton.icon(
                        onPressed: controller.goToLogin,
                        icon: const Icon(Icons.arrow_back, color: Colors.black87, size: 20),
                        label: const Text('Sign in', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold, fontSize: 16)),
                        style: TextButton.styleFrom(padding: EdgeInsets.zero),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFEED6),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          '18+ ID Ready',
                          style: TextStyle(
                            color: Color(0xFFB45309),
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Title & Subtitle
                  const Text(
                    'Create account',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.black87),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Quick sign-up with photo & ID verification for age-restricted items.',
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade600, height: 1.4),
                  ),
                  const SizedBox(height: 20),

                  // Register As Dropdown Label
                  const Text(
                    'Register as',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12, color: Color(0xFF14532D)),
                  ),
                  const SizedBox(height: 6),
                  Obx(() => DropdownButtonFormField<String>(
                        value: controller.selectedRole.value,
                        style: const TextStyle(fontSize: 14, color: Colors.black87, fontFamily: 'Plus Jakarta Sans', fontWeight: FontWeight.w500),
                        isExpanded: true,
                        dropdownColor: const Color(0xFFF4FBF7),
                        borderRadius: BorderRadius.circular(20),
                        selectedItemBuilder: (context) {
                          return controller.roles.map((role) {
                            return Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                role,
                                style: const TextStyle(fontSize: 14, color: Colors.black87, fontFamily: 'Plus Jakarta Sans', fontWeight: FontWeight.w500),
                              ),
                            );
                          }).toList();
                        },
                        items: controller.roles.map((role) => DropdownMenuItem(
                          value: role,
                          child: Center(
                            child: Text(
                              role,
                              style: const TextStyle(fontSize: 14, color: Colors.black87, fontFamily: 'Plus Jakarta Sans', fontWeight: FontWeight.w600),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        )).toList(),
                        onChanged: (val) => controller.selectedRole.value = val!,
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.card_giftcard, color: Color(0xFF15803D)),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: const BorderSide(color: Color(0xFFDCFCE7)),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: const BorderSide(color: Color(0xFFDCFCE7)),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: const BorderSide(color: Color(0xFFDCFCE7), width: 1.0),
                          ),
                          filled: true,
                          fillColor: const Color(0xFFF2FAF4),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          isDense: true,
                        ),
                      )),
                  const SizedBox(height: 20),

                  // Conditional Form Fields based on Role
                  Obx(() {
                    if (controller.selectedRole.value == 'Shopkeeper') {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // Store trading name
                          const Text('Store trading name', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12, color: Color(0xFF14532D))),
                          const SizedBox(height: 6),
                          CommonTextFormField(
                            controller: controller.storeNameController,
                            label: '',
                            hint: 'Camden Express Off-Licence',
                            prefixIcon: const Icon(Icons.store, color: Color(0xFF15803D)),
                          ),
                          const SizedBox(height: 16),

                          // Owner / manager full name
                          const Text('Owner / manager full name', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12, color: Color(0xFF14532D))),
                          const SizedBox(height: 6),
                          CommonTextFormField(
                            controller: controller.ownerNameController,
                            label: '',
                            hint: 'Rajesh Patel',
                            prefixIcon: const Icon(Icons.person_outline, color: Color(0xFF15803D)),
                          ),
                          const SizedBox(height: 16),

                          // Business email
                          const Text('Business email', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12, color: Color(0xFF14532D))),
                          const SizedBox(height: 6),
                          CommonTextFormField(
                            controller: controller.businessEmailController,
                            label: '',
                            hint: 'orders@camdenexpress.co.uk',
                            prefixIcon: const Icon(Icons.email_outlined, color: Color(0xFF15803D)),
                            keyboardType: TextInputType.emailAddress,
                          ),
                          const SizedBox(height: 16),

                          // Store telephone
                          const Text('Store telephone', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12, color: Color(0xFF14532D))),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Container(
                                width: 70,
                                height: 44,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF2FAF4),
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(color: const Color(0xFFDCFCE7)),
                                ),
                                child: const Center(
                                  child: Text('+44', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF15803D))),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: CommonTextFormField(
                                  controller: controller.storePhoneController,
                                  label: '',
                                  hint: '20 7946 0821',
                                  keyboardType: TextInputType.phone,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),

                          // Postcode & High street address
                          Row(
                            children: [
                              Expanded(
                                flex: 2,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text('Postcode', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12, color: Color(0xFF14532D))),
                                    const SizedBox(height: 6),
                                    CommonTextFormField(
                                      controller: controller.postcodeController,
                                      label: '',
                                      hint: 'NW1 ONE',
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                flex: 3,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text('High street address', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12, color: Color(0xFF14532D))),
                                    const SizedBox(height: 6),
                                    CommonTextFormField(
                                      controller: controller.addressController,
                                      label: '',
                                      hint: '142 Camden High St',
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),

                          // Store type selection
                          const Text('Store type', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12, color: Color(0xFF14532D))),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 0,
                            children: controller.storeTypes.map((type) {
                              final isSelected = controller.selectedStoreType.value == type;
                              return ChoiceChip(
                                showCheckmark: false,
                                label: Text(
                                  type,
                                  style: TextStyle(
                                    color: isSelected ? Colors.white : const Color(0xFF15803D),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                                selected: isSelected,
                                selectedColor: const Color(0xFF15803D),
                                backgroundColor: const Color(0xFFF2FAF4),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                  side: BorderSide(color: isSelected ? const Color(0xFF15803D) : const Color(0xFFDCFCE7)),
                                ),
                                onSelected: (val) => controller.selectedStoreType.value = type,
                              );
                            }).toList(),
                          ),
                          const SizedBox(height: 16),

                          // Store & Licence Verification Card
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF2FAF4),
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(color: const Color(0xFFDCFCE7)),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text('Store & Licence Verification', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.black87)),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFFFEED6),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: const Text('Required for 18+', style: TextStyle(color: Color(0xFFB45309), fontSize: 11, fontWeight: FontWeight.bold)),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 14),
                                Row(
                                  children: [
                                    Expanded(
                                      child: _buildImagePreviewOrDashedButton(
                                        context,
                                        imageUrl: controller.shopfrontPhotoUrl,
                                        icon: Icons.storefront,
                                        label: 'Shopfront Photo',
                                        onCapture: controller.captureShopfrontPhoto,
                                        onRemove: controller.removeShopfrontPhoto,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: _buildImagePreviewOrDashedButton(
                                        context,
                                        imageUrl: controller.licencePhotoUrl,
                                        icon: Icons.verified_user_outlined,
                                        label: 'Premises Licence',
                                        onCapture: controller.captureLicencePhoto,
                                        onRemove: controller.removeLicencePhoto,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    } else {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // Full name
                          const Text('Full name', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12, color: Color(0xFF14532D))),
                          const SizedBox(height: 6),
                          CommonTextFormField(
                            controller: controller.nameController,
                            label: '',
                            hint: 'Oliver Bennett',
                            prefixIcon: const Icon(Icons.person_outline, color: Color(0xFF15803D)),
                          ),
                          const SizedBox(height: 16),

                          // Email address
                          const Text('Email address', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12, color: Color(0xFF14532D))),
                          const SizedBox(height: 6),
                          CommonTextFormField(
                            controller: controller.emailController,
                            label: '',
                            hint: 'oliver.bennett@example.co.uk',
                            prefixIcon: const Icon(Icons.email_outlined, color: Color(0xFF15803D)),
                            keyboardType: TextInputType.emailAddress,
                          ),
                          const SizedBox(height: 16),

                          // Telephone number
                          const Text('Telephone number', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12, color: Color(0xFF14532D))),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Container(
                                width: 70,
                                height: 44,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF2FAF4),
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(color: const Color(0xFFDCFCE7)),
                                ),
                                child: const Center(
                                  child: Text('+44', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF15803D))),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: CommonTextFormField(
                                  controller: controller.phoneController,
                                  label: '',
                                  hint: '7700 900123',
                                  keyboardType: TextInputType.phone,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),

                          // Photo & ID Verification Card
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF2FAF4),
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(color: const Color(0xFFDCFCE7)),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text('Photo & ID Verification', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.black87)),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFFFEED6),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: const Text('For 18+ items', style: TextStyle(color: Color(0xFFB45309), fontSize: 11, fontWeight: FontWeight.bold)),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 14),
                                Row(
                                  children: [
                                    Expanded(
                                      child: _buildImagePreviewOrDashedButton(
                                        context,
                                        imageUrl: controller.customerPhotoUrl,
                                        icon: Icons.camera_alt_outlined,
                                        label: 'Customer Photo',
                                        onCapture: controller.captureCustomerPhoto,
                                        onRemove: controller.removeCustomerPhoto,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: _buildImagePreviewOrDashedButton(
                                        context,
                                        imageUrl: controller.customerIdUrl,
                                        icon: Icons.badge_outlined,
                                        label: 'Driving Licence / ID',
                                        onCapture: controller.captureCustomerId,
                                        onRemove: controller.removeCustomerId,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    }
                  }),
                  const SizedBox(height: 16),

                  // Password Field Label
                  const Text('Password', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12, color: Color(0xFF14532D))),
                  const SizedBox(height: 6),
                  CommonTextFormField(
                    controller: controller.passwordController,
                    label: '',
                    hint: '••••••••••••',
                    prefixIcon: const Icon(Icons.lock_outline, color: Color(0xFF15803D)),
                    obscureText: true,
                  ),
                  const SizedBox(height: 24),

                  // Create Account Button (#15803D / radius 30 / check icon)
                  ElevatedButton(
                    onPressed: controller.register,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF15803D),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      elevation: 1,
                      shadowColor: Colors.black.withValues(alpha: 0.1),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('Create Account', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.all(2),
                          decoration: const BoxDecoration(
                            color: Colors.white24,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.check, size: 16, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Already have an account? Sign in
                  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Already have an account? ', style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
                        GestureDetector(
                          onTap: controller.goToLogin,
                          child: const Text(
                            'Sign in',
                            style: TextStyle(color: Color(0xFF15803D), fontWeight: FontWeight.bold, fontSize: 13),
                          ),
                        ),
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

  Widget _buildImagePreviewOrDashedButton(
    BuildContext context, {
    required RxString imageUrl,
    required IconData icon,
    required String label,
    required VoidCallback onCapture,
    required VoidCallback onRemove,
  }) {
    return Obx(() {
      final url = imageUrl.value;
      if (url.isNotEmpty) {
        return Stack(
          children: [
            Container(
              height: 100,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFCBD5CF)),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: url.startsWith('http')
                    ? Image.network(
                        url,
                        width: double.infinity,
                        height: 100,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          color: Colors.green.withValues(alpha: 0.1),
                          child: Center(child: Icon(icon, color: const Color(0xFF15803D))),
                        ),
                      )
                    : Image.file(
                        File(url),
                        width: double.infinity,
                        height: 100,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          color: Colors.green.withValues(alpha: 0.1),
                          child: Center(child: Icon(icon, color: const Color(0xFF15803D))),
                        ),
                      ),
              ),
            ),
            Positioned(
              top: 6,
              right: 6,
              child: GestureDetector(
                onTap: onRemove,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.black54,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.close, size: 16, color: Colors.white),
                ),
              ),
            ),
          ],
        );
      } else {
        return _buildDashedVerificationButton(
          context,
          icon: icon,
          label: label,
          onPressed: onCapture,
        );
      }
    });
  }

  Widget _buildDashedVerificationButton(BuildContext context, {required IconData icon, required String label, required VoidCallback onPressed}) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(16),
      child: CustomPaint(
        painter: DashedRectPainter(
          color: const Color(0xFFCBD5CF),
          radius: 16,
        ),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: const Color(0xFF15803D), size: 22),
              const SizedBox(height: 8),
              Text(
                label,
                style: const TextStyle(
                  color: Color(0xFF14532D),
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DashedRectPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double gap;
  final double radius;

  DashedRectPainter({
    required this.color,
    this.strokeWidth = 1.5,
    this.gap = 5.0,
    this.radius = 16.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final RRect rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Radius.circular(radius),
    );

    final Path path = Path()..addRRect(rrect);
    for (PathMetric metric in path.computeMetrics()) {
      double distance = 0.0;
      bool draw = true;
      while (distance < metric.length) {
        double len = gap;
        if (draw) {
          canvas.drawPath(
            metric.extractPath(distance, distance + len),
            paint,
          );
        }
        distance += len;
        draw = !draw;
      }
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
