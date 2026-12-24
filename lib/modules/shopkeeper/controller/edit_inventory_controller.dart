import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../utils/app_snackbar.dart';

class EditInventoryController extends GetxController {
  final nameController = TextEditingController();
  final priceController = TextEditingController();
  final stockController = TextEditingController();
  RxBool isAgeRestricted = false.obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments is Map<String, dynamic>) {
      final args = Get.arguments as Map<String, dynamic>;
      nameController.text = args['name'] ?? '';
      priceController.text = args['price'] ?? '';
      stockController.text = args['stock'] ?? '';
      isAgeRestricted.value = args['isAgeRestricted'] ?? false;
    } else {
      nameController.text = 'Whole Milk (2 Pints)';
      priceController.text = '1.45';
      stockController.text = '42';
      isAgeRestricted.value = false;
    }
  }

  void saveInventory() {
    if (nameController.text.isEmpty || priceController.text.isEmpty) {
      AppSnackbar.showError('Error', 'Please fill in product name and price');
      return;
    }
    AppSnackbar.showSuccess('Inventory Updated', '${nameController.text} updated successfully (£${priceController.text}, Stock: ${stockController.text})');
    Get.back();
  }
}
