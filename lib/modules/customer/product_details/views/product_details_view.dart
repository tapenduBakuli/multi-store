import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/product_controller.dart';
import 'package:multi_store/utils/text_utils/text_utils.dart';

class ProductDetailsView extends GetView<ProductController> {
  const ProductDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(controller.product.name)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.network(
              controller.product.imageUrl,
              height: 250,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                height: 250,
                width: double.infinity,
                color: Colors.grey.withValues(alpha: 0.2),
                child: const Icon(Icons.shopping_bag, size: 60, color: Colors.grey),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(controller.product.name, style: TextUtils.heading1(context)),
                      ),
                      Text('£${controller.product.price.toStringAsFixed(2)}', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.green)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Chip(
                    label: Text(controller.product.category),
                    backgroundColor: Colors.green.withValues(alpha: 0.1),
                  ),
                  const SizedBox(height: 16),
                  Text('Description', style: TextUtils.heading2(context)),
                  const SizedBox(height: 8),
                  Text(controller.product.description, style: TextUtils.bodyText(context)),
                  const SizedBox(height: 24),
                  if (controller.product.isAgeRestricted) ...[
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.amber.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.amber),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.warning_amber_rounded, color: Colors.orange),
                              const SizedBox(width: 8),
                              Text('age_verification'.tr, style: const TextStyle(fontWeight: FontWeight.bold)),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text('age_verification_desc'.tr, style: TextUtils.bodyText(context)),
                          const SizedBox(height: 12),
                          Obx(() => CheckboxListTile(
                                title: Text('i_am_18_plus'.tr),
                                value: controller.isAgeConfirmed.value,
                                onChanged: (val) => controller.isAgeConfirmed.value = val ?? false,
                                controlAffinity: ListTileControlAffinity.leading,
                                contentPadding: EdgeInsets.zero,
                              )),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                  ElevatedButton.icon(
                    onPressed: controller.confirmAgeAndAddToCart,
                    icon: const Icon(Icons.shopping_cart),
                    label: const Text('Add to Click & Collect Cart'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
