import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/add_inventory_controller.dart';
import 'package:multi_store/utils/common_text_form_field.dart';
import 'package:multi_store/utils/text_utils/text_utils.dart';

class AddInventoryView extends GetView<AddInventoryController> {
  const AddInventoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add New Inventory Item')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('New Product Details', style: TextUtils.heading1(context)),
                const SizedBox(height: 20),
                CommonTextFormField(
                  controller: controller.nameController,
                  label: 'Product Name',
                  hint: 'e.g., Cadbury Dairy Milk 200g',
                  prefixIcon: const Icon(Icons.shopping_bag),
                ),
                const SizedBox(height: 16),
                Text('Category', style: TextUtils.heading2(context)),
                const SizedBox(height: 8),
                Obx(() => DropdownButtonFormField<String>(
                      value: controller.selectedCategory.value,
                      items: controller.categories.map((cat) => DropdownMenuItem(value: cat, child: Text(cat))).toList(),
                      onChanged: (val) => controller.selectedCategory.value = val!,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                        filled: true,
                        fillColor: Theme.of(context).cardColor,
                      ),
                    )),
                const SizedBox(height: 16),
                CommonTextFormField(
                  controller: controller.priceController,
                  label: 'Price (£)',
                  hint: '2.50',
                  prefixIcon: const Icon(Icons.currency_pound),
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                ),
                const SizedBox(height: 16),
                CommonTextFormField(
                  controller: controller.stockController,
                  label: 'Available Units (Stock)',
                  hint: '50',
                  prefixIcon: const Icon(Icons.inventory),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 16),
                CommonTextFormField(
                  controller: controller.imageUrlController,
                  label: 'Product Image URL',
                  hint: 'https://images.unsplash.com/...',
                  prefixIcon: const Icon(Icons.image),
                ),
                const SizedBox(height: 16),
                Obx(() => SwitchListTile(
                      title: const Text('Age-Restricted Product (18+ / Alcohol / Vape / Tobacco / Lottery)'),
                      value: controller.isAgeRestricted.value,
                      onChanged: (val) => controller.isAgeRestricted.value = val,
                      secondary: const Icon(Icons.warning_amber_rounded, color: Colors.orange),
                    )),
                const SizedBox(height: 32),
                ElevatedButton.icon(
                  onPressed: controller.saveNewProduct,
                  icon: const Icon(Icons.add),
                  label: const Text('Add Product to Inventory', style: TextStyle(fontSize: 16)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
