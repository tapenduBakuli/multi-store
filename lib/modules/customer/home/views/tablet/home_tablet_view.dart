import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/home_controller.dart';
import 'package:multi_store/utils/text_utils/text_utils.dart';

class HomeTabletView extends GetView<HomeController> {
  const HomeTabletView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${'nearby_stores'.tr} (Tablet View)'),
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
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 950),
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
            child: Column(
              children: [
                TextField(
                  decoration: InputDecoration(
                    hintText: 'search_hint'.tr,
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    filled: true,
                    fillColor: Theme.of(context).cardColor,
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 50,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      _buildCategoryChip('Groceries', Icons.local_grocery_store),
                      _buildCategoryChip('Liquor', Icons.wine_bar),
                      _buildCategoryChip('Tobacco & Vapes', Icons.smoking_rooms),
                      _buildCategoryChip('Lottery', Icons.card_giftcard),
                      _buildCategoryChip('Soft Drinks', Icons.local_drink),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Participating Stores', style: TextUtils.heading2(context)),
                ),
                const SizedBox(height: 12),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final cardWidth = (constraints.maxWidth - 16) / 2;
                    return Obx(() => Wrap(
                          spacing: 16,
                          runSpacing: 16,
                          children: controller.stores.map((store) {
                            return SizedBox(
                              width: cardWidth > 0 ? cardWidth : 400,
                              child: Card(
                                margin: EdgeInsets.zero,
                                child: InkWell(
                                  onTap: () => controller.selectStore(store),
                                  borderRadius: BorderRadius.circular(12),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      ClipRRect(
                                        borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                                        child: Image.network(
                                          store.imageUrl,
                                          height: 120,
                                          width: double.infinity,
                                          fit: BoxFit.cover,
                                          errorBuilder: (context, error, stackTrace) => Container(
                                            height: 120,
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
                                            Text(store.address, style: TextUtils.caption(context), maxLines: 1, overflow: TextOverflow.ellipsis),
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
                              ),
                            );
                          }).toList(),
                        ));
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryChip(String label, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      child: ActionChip(
        avatar: Icon(icon, size: 18),
        label: Text(label),
        onPressed: () {},
      ),
    );
  }
}
