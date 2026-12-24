import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:multi_store/utils/app_snackbar.dart';
import 'package:multi_store/routes/routes.dart';

class RegisterController extends GetxController {
  // Customer controllers
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  
  // Shopkeeper controllers
  final storeNameController = TextEditingController();
  final ownerNameController = TextEditingController();
  final businessEmailController = TextEditingController();
  final storePhoneController = TextEditingController();
  final postcodeController = TextEditingController();
  final addressController = TextEditingController();
  
  RxString selectedRole = 'Customer — Shop & Collect'.obs;
  RxString selectedStoreType = 'Convenience Store'.obs;
  
  // Image capture states
  RxString customerPhotoUrl = ''.obs;
  RxString customerIdUrl = ''.obs;
  RxString shopfrontPhotoUrl = ''.obs;
  RxString licencePhotoUrl = ''.obs;

  final roles = ['Customer — Shop & Collect', 'Shopkeeper'];
  final storeTypes = ['Convenience Store', 'Off-Licence (18+)', 'Newsagent'];

  final ImagePicker _picker = ImagePicker();

  Future<void> pickOrCaptureImage(RxString imageUrlRx, String title) async {
    Get.bottomSheet(
      Material(
        color: Theme.of(Get.context!).cardColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        child: Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Upload $title', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 16),
              ListTile(
                leading: const Icon(Icons.camera_alt, color: Color(0xFF15803D)),
                title: const Text('Take Photo (Camera)'),
                onTap: () async {
                  Get.back();
                  final XFile? image = await _picker.pickImage(source: ImageSource.camera);
                  if (image != null) {
                    imageUrlRx.value = image.path;
                    AppSnackbar.showSuccess('Photo Captured', '$title captured successfully from camera.');
                  }
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library, color: Color(0xFF15803D)),
                title: const Text('Choose from Gallery (Upload)'),
                onTap: () async {
                  Get.back();
                  final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
                  if (image != null) {
                    imageUrlRx.value = image.path;
                    AppSnackbar.showSuccess('Photo Uploaded', '$title uploaded from device gallery.');
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void captureCustomerPhoto() => pickOrCaptureImage(customerPhotoUrl, 'Customer Photo');
  void removeCustomerPhoto() => customerPhotoUrl.value = '';

  void captureCustomerId() => pickOrCaptureImage(customerIdUrl, 'Driving Licence / ID');
  void removeCustomerId() => customerIdUrl.value = '';

  void captureShopfrontPhoto() => pickOrCaptureImage(shopfrontPhotoUrl, 'Shopfront Photo');
  void removeShopfrontPhoto() => shopfrontPhotoUrl.value = '';

  void captureLicencePhoto() => pickOrCaptureImage(licencePhotoUrl, 'Premises Licence');
  void removeLicencePhoto() => licencePhotoUrl.value = '';

  void register() {
    /*
    if (selectedRole.value == 'Shopkeeper') {
      if (storeNameController.text.isEmpty || ownerNameController.text.isEmpty || businessEmailController.text.isEmpty) {
        AppSnackbar.showError('Error', 'Please fill in all shopkeeper & store details.');
        return;
      }
    } else {
      if (nameController.text.isEmpty || emailController.text.isEmpty) {
        AppSnackbar.showError('Error', 'Please fill in all customer registration fields.');
        return;
      }
    }
    */
    final dest = selectedRole.value == 'Shopkeeper'
        ? (businessEmailController.text.trim().isNotEmpty ? businessEmailController.text.trim() : 'shopkeeper@ukstore.com')
        : (emailController.text.trim().isNotEmpty ? emailController.text.trim() : 'oliver.bennett@example.co.uk');

    AppSnackbar.showSuccess('OTP Sent', 'Verification code sent to $dest');
    Get.toNamed(Routes.otpVerification, arguments: {
      'destination': dest,
      'flow': 'register',
    });
  }

  void goToLogin() {
    Get.back();
  }
}
