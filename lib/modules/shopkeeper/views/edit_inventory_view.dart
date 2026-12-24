import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/edit_inventory_controller.dart';
import '../../../utils/common_text_form_field.dart';
import '../../../utils/text_utils/text_utils.dart';

class EditInventoryView extends GetView<EditInventoryController> {
  const EditInventoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Product & Pricing')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Product Details & Inventory', style: TextUtils.heading1(context)),
            const SizedBox(height: 20),
            CommonTextFormField(
              controller: controller.nameController,
              label: 'Product Name',
              hint: 'e.g., Stella Artois 4-pack',
              prefixIcon: const Icon(Icons.shopping_bag),
            ),
            const SizedBox(height: 16),
            CommonTextFormField(
              controller: controller.priceController,
              label: 'Price (£)',
              hint: '6.50',
              prefixIcon: const Icon(Icons.currency_pound),
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
            ),
            const SizedBox(height: 16),
            CommonTextFormField(
              controller: controller.stockController,
              label: 'Stock Quantity',
              hint: '25',
              prefixIcon: const Icon(Icons.inventory),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            Obx(() => SwitchListTile(
                  title: const Text('Age-Restricted Product (18+ / Alcohol / Vape / Tobacco)'),
                  value: controller.isAgeRestricted.value,
                  onChanged: (val) => controller.isAgeRestricted.value = val,
                  secondary: const Icon(Icons.warning_amber_rounded, color: Colors.orange),
                )),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: controller.saveInventory,
              style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14)),
              child: const Text('Save Changes', style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}
