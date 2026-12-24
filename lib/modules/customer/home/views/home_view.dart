import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/home_controller.dart';
import 'tablet/home_tablet_view.dart';
import 'package:multi_store/device_manager/device_manager.dart';
import 'package:multi_store/utils/text_utils/text_utils.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (DeviceManager.isTablet(constraints.maxWidth)) {
          return const HomeTabletView();
        }

        return Scaffold(
          appBar: AppBar(
            title: Text('nearby_stores'.tr),
            actions: [
              IconButton(
                icon: const Icon(Icons.receipt_long),
                onPressed: controller.goToOrders,
                tooltip: 'My Orders',
              ),
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: controller.goToCart,
                tooltip: 'Cart',
              ),
              IconButton(
                icon: const Icon(Icons.notifications),
                onPressed: controller.goToNotifications,
              ),
              IconButton(
                icon: const Icon(Icons.person),
                onPressed: controller.goToProfile,
              ),
            ],
          ),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'search_hint'.tr,
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    filled: true,
                    fillColor: Theme.of(context).cardColor,
                  ),
                ),
              ),
              SizedBox(
                height: 50,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    _buildCategoryChip('Groceries', Icons.local_grocery_store),
                    _buildCategoryChip('Liquor', Icons.wine_bar),
                    _buildCategoryChip('Tobacco & Vapes', Icons.smoking_rooms),
                    _buildCategoryChip('Lottery', Icons.card_giftcard),
                    _buildCategoryChip('Soft Drinks', Icons.local_drink),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: Obx(() => ListView.builder(
                      itemCount: controller.stores.length,
                      padding: const EdgeInsets.all(16),
                      itemBuilder: (context, index) {
                        final store = controller.stores[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 16),
                          child: InkWell(
                            onTap: () => controller.selectStore(store),
                            borderRadius: BorderRadius.circular(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ClipRRect(
                                  borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                                  child: Image.network(
                                    store.imageUrl,
                                    height: 140,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) => Container(
                                      height: 140,
                                      width: double.infinity,
                                      color: Colors.grey.withValues(alpha: 0.2),
                                      child: const Icon(Icons.storefront, size: 40, color: Colors.grey),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Text(
                                              store.name,
                                              style: TextUtils.heading2(context),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                            decoration: BoxDecoration(
                                              color: store.isOpen ? Colors.green.withValues(alpha: 0.2) : Colors.red.withValues(alpha: 0.2),
                                              borderRadius: BorderRadius.circular(6),
                                            ),
                                            child: Text(
                                              store.isOpen ? 'Open Now' : 'Closed',
                                              style: TextStyle(
                                                color: store.isOpen ? Colors.green : Colors.red,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 12,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 4),
                                      Text(store.address, style: TextUtils.caption(context)),
                                      const SizedBox(height: 8),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              const Icon(Icons.location_on, size: 16, color: Colors.grey),
                                              const SizedBox(width: 4),
                                              Text(store.distance, style: TextUtils.bodyText(context)),
                                            ],
                                          ),
                                          Row(
                                            children: [
                                              const Icon(Icons.star, size: 16, color: Colors.amber),
                                              const SizedBox(width: 4),
                                              Text('${store.rating}', style: TextUtils.bodyText(context)),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    )),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCategoryChip(String label, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: ActionChip(
        avatar: Icon(icon, size: 18),
        label: Text(label),
        onPressed: () {},
      ),
    );
  }
}
