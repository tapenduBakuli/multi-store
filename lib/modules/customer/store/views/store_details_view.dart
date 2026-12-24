import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/store_controller.dart';
import 'package:multi_store/device_manager/device_manager.dart';
import 'package:multi_store/utils/text_utils/text_utils.dart';

class StoreDetailsView extends GetView<StoreController> {
  const StoreDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isTablet = DeviceManager.isTablet(size.width);
    final crossAxisCount = isTablet ? 3 : 2;

    return Scaffold(
      appBar: AppBar(
        title: Text(controller.store.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: controller.goToCart,
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: isTablet ? 1000 : double.infinity),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                color: Theme.of(context).cardColor,
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        controller.store.imageUrl,
                        width: 80,
                        height: 80,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          width: 80,
                          height: 80,
                          color: Colors.grey.withValues(alpha: 0.2),
                          child: const Icon(Icons.store, color: Colors.grey),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(controller.store.name, style: TextUtils.heading2(context)),
                          const SizedBox(height: 4),
                          Text(controller.store.address, style: TextUtils.caption(context)),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(Icons.star, color: Colors.amber, size: 16),
                              Text(' ${controller.store.rating} • Click & Collect Available'),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Product Catalogue & Offers', style: TextUtils.heading2(context)),
                ),
              ),
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final totalPadding = 32.0;
                    final totalSpacing = (crossAxisCount - 1) * 12.0;
                    final itemWidth = (constraints.maxWidth - totalPadding - totalSpacing) / crossAxisCount;

                    return Obx(() => SingleChildScrollView(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          child: Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            children: controller.products.map((product) {
                              return SizedBox(
                                width: itemWidth > 0 ? itemWidth : 160,
                                child: Card(
                                  margin: EdgeInsets.zero,
                                  child: InkWell(
                                    onTap: () => controller.selectProduct(product),
                                    borderRadius: BorderRadius.circular(12),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Stack(
                                          children: [
                                            ClipRRect(
                                              borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                                              child: Image.network(
                                                product.imageUrl,
                                                height: isTablet ? 130 : 110,
                                                width: double.infinity,
                                                fit: BoxFit.cover,
                                                errorBuilder: (context, error, stackTrace) => Container(
                                                  height: isTablet ? 130 : 110,
                                                  width: double.infinity,
                                                  color: Colors.grey.withValues(alpha: 0.2),
                                                  child: const Icon(Icons.shopping_bag, color: Colors.grey),
                                                ),
                                              ),
                                            ),
                                            if (product.isAgeRestricted)
                                              Positioned(
                                                top: 8,
                                                right: 8,
                                                child: Container(
                                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                                  decoration: BoxDecoration(
                                                    color: Colors.red,
                                                    borderRadius: BorderRadius.circular(4),
                                                  ),
                                                  child: const Text('18+', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                                                ),
                                              ),
                                          ],
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(10.0),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                product.name,
                                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                              const SizedBox(height: 4),
                                              Text('£${product.price.toStringAsFixed(2)}', style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                                              const SizedBox(height: 8),
                                              Obx(() {
                                                final qty = controller.getProductQuantity(product);
                                                if (qty == 0) {
                                                  return SizedBox(
                                                    width: double.infinity,
                                                    height: 32,
                                                    child: ElevatedButton(
                                                      onPressed: () => controller.incrementProduct(product),
                                                      style: ElevatedButton.styleFrom(padding: EdgeInsets.zero),
                                                      child: const Text('Add', style: TextStyle(fontSize: 12)),
                                                    ),
                                                  );
                                                } else {
                                                  return Container(
                                                    height: 32,
                                                    decoration: BoxDecoration(
                                                      color: Colors.green.withValues(alpha: 0.15),
                                                      borderRadius: BorderRadius.circular(8),
                                                      border: Border.all(color: Colors.green),
                                                    ),
                                                    child: Row(
                                                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                      children: [
                                                        InkWell(
                                                          onTap: () => controller.decrementProduct(product),
                                                          child: const Padding(
                                                            padding: EdgeInsets.symmetric(horizontal: 6),
                                                            child: Icon(Icons.remove, size: 16, color: Colors.green),
                                                          ),
                                                        ),
                                                        Text('$qty', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green, fontSize: 13)),
                                                        InkWell(
                                                          onTap: () => controller.incrementProduct(product),
                                                          child: const Padding(
                                                            padding: EdgeInsets.symmetric(horizontal: 6),
                                                            child: Icon(Icons.add, size: 16, color: Colors.green),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  );
                                                }
                                              }),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ));
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
