import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:multi_store/utils/app_snackbar.dart';

class AddInventoryController extends GetxController {
  final nameController = TextEditingController();
  final priceController = TextEditingController();
  final stockController = TextEditingController();
  final imageUrlController = TextEditingController(text: 'https://images.unsplash.com/photo-1550583724-b2692b85b150?w=400');
  
  RxString selectedCategory = 'Groceries'.obs;
  RxBool isAgeRestricted = false.obs;

  final categories = ['Groceries', 'Liquor', 'Tobacco & Vapes', 'Lottery', 'Soft Drinks & Snacks'];

  void saveNewProduct() {
    if (nameController.text.isEmpty || priceController.text.isEmpty || stockController.text.isEmpty) {
      AppSnackbar.showError('Error', 'Please fill in all product details (name, price, stock)');
      return;
    }

    AppSnackbar.showSuccess('Product Added', '${nameController.text} added successfully to store inventory (£${priceController.text}, Stock: ${stockController.text})');
    Get.back();
  }
}
