import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/shopkeeper_controller.dart';
import 'package:multi_store/utils/text_utils/text_utils.dart';
import 'package:multi_store/routes/routes.dart';

class ShopkeeperDashboardView extends GetView<ShopkeeperController> {
  const ShopkeeperDashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('shopkeeper_dashboard'.tr),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Get.offAllNamed(Routes.login),
          ),
        ],
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4, offset: const Offset(0, 2))],
                  ),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        backgroundColor: Colors.green,
                        child: Icon(Icons.store, color: Colors.white),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Londis Express - Camden', style: TextUtils.heading2(context)),
                            const Text('Store ID: UK-STORE-001 • Tablet Mode Connected'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Center(
                  child: Obx(() => ToggleButtons(
                        isSelected: [
                          controller.activeTab.value == 0,
                          controller.activeTab.value == 1,
                          controller.activeTab.value == 2,
                        ],
                        onPressed: (index) => controller.activeTab.value = index,
                        borderRadius: BorderRadius.circular(8),
                        fillColor: Colors.green.withValues(alpha: 0.2),
                        constraints: const BoxConstraints(minHeight: 40, minWidth: 110),
                        children: const [
                          Text('Incoming', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                          Text('History', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                          Text('Inventory', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                        ],
                      )),
                ),
                const SizedBox(height: 16),
                Obx(() {
                  if (controller.activeTab.value == 0) {
                    return Column(
                      children: [
                        _buildIncomingOrderCard(
                          context,
                          orderId: 'UK-8921',
                          customer: 'John Doe',
                          items: '2x Whole Milk, 1x Stella Artois 4-pack',
                          total: '£7.95',
                          status: 'Ready for Collection',
                        ),
                        _buildIncomingOrderCard(
                          context,
                          orderId: 'UK-8925',
                          customer: 'Sarah Smith',
                          items: '1x Lost Mary Vape, 2x Walkers Crisps',
                          total: '£10.49',
                          status: 'Being Prepared',
                        ),
                      ],
                    );
                  } else if (controller.activeTab.value == 1) {
                    return Column(
                      children: [
                        _buildHistoryOrderCard(
                          context,
                          orderId: 'UK-8840',
                          customer: 'David Miller',
                          items: '1x Warburtons Bread, 2x Whole Milk',
                          total: '£4.25',
                          status: 'Collected',
                          date: 'Today, 14:30',
                        ),
                        _buildHistoryOrderCard(
                          context,
                          orderId: 'UK-8812',
                          customer: 'Emma Watson',
                          items: '1x Stella Artois Lager Beer',
                          total: '£6.50',
                          status: 'Collected',
                          date: 'Yesterday, 18:15',
                        ),
                      ],
                    );
                  } else {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ElevatedButton.icon(
                          onPressed: () => Get.toNamed(Routes.addInventory),
                          icon: const Icon(Icons.add),
                          label: const Text('Add New Product / Item'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                        ),
                        const SizedBox(height: 12),
                        _buildInventoryItem(context, 'Whole Milk (2 Pints)', '£1.45', 'In Stock (42 units)', isAgeRestricted: false),
                        _buildInventoryItem(context, 'Warburtons White Bread', '£1.35', 'In Stock (18 units)', isAgeRestricted: false),
                        _buildInventoryItem(context, 'Stella Artois Lager Beer', '£6.50', 'In Stock (24 packs)', isAgeRestricted: true),
                        _buildInventoryItem(context, 'Lost Mary BM600 Vape', '£5.99', 'Low Stock (5 units)', isAgeRestricted: true),
                      ],
                    );
                  }
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildIncomingOrderCard(BuildContext context, {required String orderId, required String customer, required String items, required String total, required String status}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Order #$orderId', style: TextUtils.heading2(context)),
                Text(total, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.green)),
              ],
            ),
            const SizedBox(height: 4),
            Text('Customer: $customer'),
            const SizedBox(height: 4),
            Text('Items: $items'),
            const Divider(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text('Status: $status', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.orange)),
                ),
                const SizedBox(width: 8),
                ElevatedButton.icon(
                  onPressed: () => controller.printReceipt(orderId),
                  icon: const Icon(Icons.print, size: 16),
                  label: const Text('Print Receipt'),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHistoryOrderCard(BuildContext context, {required String orderId, required String customer, required String items, required String total, required String status, required String date}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Order #$orderId', style: TextUtils.heading2(context)),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: Colors.blue.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(6)),
                  child: Text(status, style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 12)),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text('Customer: $customer • $date'),
            const SizedBox(height: 4),
            Text('Items: $items'),
            const Divider(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Completed & Handed Over'),
                Text(total, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.green)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInventoryItem(BuildContext context, String name, String price, String stock, {bool isAgeRestricted = false}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('Price: $price • $stock'),
        trailing: IconButton(
          icon: const Icon(Icons.edit),
          onPressed: () => Get.toNamed(Routes.editInventory, arguments: {
            'name': name,
            'price': price.replaceAll('£', ''),
            'stock': stock.replaceAll(RegExp(r'[^0-9]'), ''),
            'isAgeRestricted': isAgeRestricted,
          }),
        ),
      ),
    );
  }
}
