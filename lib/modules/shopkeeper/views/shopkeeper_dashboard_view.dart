import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/shopkeeper_controller.dart';
import 'package:multi_store/utils/colors/app_colors.dart';

class ShopkeeperDashboardView extends GetView<ShopkeeperController> {
  const ShopkeeperDashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfaceLight,
      body: SafeArea(
        child: Stack(
          fit: StackFit.expand,
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Top Store Header Card
                  // Dynamic Tab Content
                  Obx(() {
                    if (controller.activeTab.value == 0) {
                      return _buildOrdersTab(context);
                    } else if (controller.activeTab.value == 1) {
                      return _buildHistoryTab(context);
                    } else {
                      return _buildInventoryTab(context);
                    }
                  }),
                ],
              ),
            ),

            // Floating Bottom Navigation Bar
            Positioned(
              bottom: 0,
              left: 24,
              right: 24,
              child: Center(
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 360),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceLight,
                    borderRadius: BorderRadius.circular(40),
                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 16, offset: const Offset(0, 4))],
                    border: Border.all(color: AppColors.borderLight),
                  ),
                  child: Obx(() => Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildNavItem(context, icon: Icons.grid_view_rounded, label: 'Orders', index: 0),
                          _buildNavItem(context, icon: Icons.history_rounded, label: 'History', index: 1),
                          _buildNavItem(context, icon: Icons.inventory_2_outlined, label: 'Inventory', index: 2),
                        ],
                      )),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrdersTab(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Sub-tabs: Incoming (2) vs Ready (1)
        Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: const BoxDecoration(
                color: AppColors.brandGreen,
                shape: BoxShape.circle,
              ),
              child: const Center(
                child: Icon(Icons.storefront, color: AppColors.surfaceLight, size: 26),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Camden Express Off-Licence',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.textDark),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Text('UK-STORE-001 ', style: TextStyle(fontSize: 12, color: AppColors.textMutedDark,fontWeight: FontWeight.w400)),
                      Container(
                        width: 7,
                        height: 7,
                        decoration: const BoxDecoration(color: AppColors.textMutedDark, shape: BoxShape.circle,),
                      ),
                      const Text(' Printer Ready', style: TextStyle(fontSize: 12, color: AppColors.textMutedDark, fontWeight: FontWeight.w400)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Container(
              decoration: const BoxDecoration(
                color: Color(0xFFDCFCE7),
                shape: BoxShape.circle,
              ),
              child: IconButton(
                onPressed: controller.logout,
                icon: const Icon(Icons.logout, color: AppColors.brandGreenDark, size: 20),
                tooltip: 'Logout',
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            GestureDetector(
              onTap: () => controller.incomingSubTab.value = 0,
              child: Obx(() => Container(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                    decoration: BoxDecoration(
                      color: controller.incomingSubTab.value == 0 ? const Color(0xFFC2410C) : AppColors.cardBgLight,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Incoming (2)',
                      style: TextStyle(
                        color: controller.incomingSubTab.value == 0 ? AppColors.surfaceLight : AppColors.brandGreenDark,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  )),
            ),
            const SizedBox(width: 10),
            GestureDetector(
              onTap: () => controller.incomingSubTab.value = 1,
              child: Obx(() => Container(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                    decoration: BoxDecoration(
                      color: controller.incomingSubTab.value == 1 ? AppColors.brandGreen : AppColors.cardBgLight,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Ready (1)',
                      style: TextStyle(
                        color: controller.incomingSubTab.value == 1 ? AppColors.surfaceLight : AppColors.brandGreenDark,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  )),
            ),
          ],
        ),
        const SizedBox(height: 20),

        // Order Card 1: Being Prepared
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppColors.surfaceLight,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppColors.brandGreen, width: 2),
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 4))],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Text('#UK-8921', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: AppColors.brandGreen)),
                      const SizedBox(width: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(color: AppColors.registerInputBg, borderRadius: BorderRadius.circular(10)),
                        child: const Text('PIN 4819', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.brandGreenDark)),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(color: const Color(0xFFFFEED6), borderRadius: BorderRadius.circular(16)),
                    child: const Text('Being Prepared', style: TextStyle(color: Color(0xFFB45309), fontWeight: FontWeight.bold, fontSize: 12)),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              const Text('Oliver Bennett • Paid Online', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: AppColors.textDark)),
              const SizedBox(height: 3),
              Text('3 items • £9.50 • Ordered 14:12', style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF1F2),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFFECDD3)),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.warning_amber_rounded, color: Color(0xFFE11D48), size: 20),
                    SizedBox(width: 10),
                    Text('Verify 18+ Photo ID at collection', style: TextStyle(color: Color(0xFF9F1239), fontWeight: FontWeight.bold, fontSize: 13)),
                  ],
                ),
              ),
              const Divider(height: 24, color: AppColors.dividerLight),
              _itemRow('1x Semi-Skimmed Milk 2L', '£1.65'),
              _itemRow('1x White Sliced Bread 800g', '£1.35'),
              _itemRow('1x Chilled Lager 4-Pack (18+)', '£6.50'),
              const Divider(height: 24, color: AppColors.dividerLight),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => controller.printReceipt('UK-8921'),
                      icon: const Icon(Icons.print, size: 18),
                      label: const Text('Receipt', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                        side: const BorderSide(color: AppColors.borderLight),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => controller.markReady('UK-8921'),
                      icon: const Icon(Icons.check_circle_outline, size: 18),
                      label: const Text('Mark Ready', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.brandGreen,
                        foregroundColor: AppColors.surfaceLight,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // Order Card 2: Received
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppColors.surfaceLight,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppColors.borderLight),
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 3))],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Text('#UK-8924', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: AppColors.brandGreen)),
                      const SizedBox(width: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(color: AppColors.registerInputBg, borderRadius: BorderRadius.circular(10)),
                        child: const Text('PIN 7302', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.brandGreenDark)),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(color: AppColors.cardBgLight, borderRadius: BorderRadius.circular(16)),
                    child: const Text('Received', style: TextStyle(color: AppColors.brandGreen, fontWeight: FontWeight.bold, fontSize: 12)),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const Text('Amelia Clarke • Pay at Store', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: AppColors.textDark)),
              const SizedBox(height: 2),
              Text('5 items • £14.20 • Ordered 14:26', style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
              const Divider(height: 24, color: AppColors.dividerLight),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => controller.printReceipt('UK-8924'),
                      icon: const Icon(Icons.print, size: 18),
                      label: const Text('Receipt', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                        side: const BorderSide(color: AppColors.borderLight),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => controller.startPacking('UK-8924'),
                      icon: const Icon(Icons.inventory_2_outlined, size: 18),
                      label: const Text('Start Packing', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFC2410C),
                        foregroundColor: AppColors.surfaceLight,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHistoryTab(BuildContext context) {
    final List<Map<String, dynamic>> history = [
      {'id': 'UK-8918', 'customer': 'Charlotte Evans', 'items': '4 items', 'total': '£12.40', 'time': 'Today, 13:48'},
      {'id': 'UK-8914', 'customer': 'Mohammed Ali', 'items': '2 items', 'total': '£5.85', 'time': 'Today, 11:20'},
     // {'id': 'UK-8902', 'customer': 'Hannah Taylor', 'items': '6 items', 'total': '£18.90', 'time': 'Yesterday'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Order History', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                const SizedBox(height: 2),
                Text('Camden Express Off-Licence', style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
              ],
            ),
            Container(
              decoration: const BoxDecoration(
                color: Color(0xFFDCFCE7),
                shape: BoxShape.circle,
              ),
              child: IconButton(
                onPressed: controller.logout,
                icon: const Icon(Icons.exit_to_app, color: AppColors.brandGreen, size: 20),
                tooltip: 'Logout',
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        TextField(
          decoration: InputDecoration(
            hintText: 'Search #UK- order ID...',
            prefixIcon: const Icon(Icons.search, color: AppColors.brandGreen),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: AppColors.cardBorderLight)),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: AppColors.cardBorderLight)),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: AppColors.brandGreen, width: 1.5)),
            filled: true,
            fillColor: AppColors.cardBgLight,
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
          ),
        ),
        const SizedBox(height: 20),
        ...history.map((h) => Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppColors.surfaceLight,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: AppColors.borderLight),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 6, offset: const Offset(0, 2))],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('#${h['id']}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.brandGreen)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(color: AppColors.cardBgLight, borderRadius: BorderRadius.circular(12)),
                        child: const Text('Collected', style: TextStyle(color: AppColors.brandGreen, fontWeight: FontWeight.bold, fontSize: 12)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text('${h['customer']} • ${h['items']}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: AppColors.textDark)),
                  const Divider(height: 24, color: AppColors.dividerLight),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('${h['time']} • ${h['total']}', style: TextStyle(fontSize: 13, color: Colors.grey.shade600, fontWeight: FontWeight.w500)),
                      OutlinedButton.icon(
                        onPressed: () => controller.reprintOrder(h['id'] as String),
                        icon: const Icon(Icons.print, size: 16),
                        label: const Text('Reprint', style: TextStyle(fontWeight: FontWeight.bold)),
                        style: OutlinedButton.styleFrom(
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          side: const BorderSide(color: AppColors.borderLight),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            )),
      ],
    );
  }

  Widget _buildInventoryTab(BuildContext context) {
    final List<Map<String, dynamic>> inventory = [
      {'name': 'British Semi-Skimmed Milk 2L', 'barcode': '5012345678901', 'price': '1.65', 'stock': '24 in stock', 'badge': '', 'isLow': false, 'image': 'https://images.unsplash.com/photo-1550583724-b2692b85b150?w=200'},
      {'name': 'White Sliced Bread 800g', 'barcode': '5012345678902', 'price': '1.35', 'stock': '18 in stock', 'badge': '20% OFF', 'isLow': false, 'image': 'https://images.unsplash.com/photo-1509440159596-0249088772ff?w=200'},
      {'name': 'Chilled Lager 4-Pack (18+)', 'barcode': '5012345678914', 'price': '6.50', 'stock': '4 left — Low', 'badge': '18+', 'isLow': true, 'image': 'https://images.unsplash.com/photo-1608270119061-464c23f2f51e?w=200'},
      {'name': 'Chilled Lager 4-Pack (18+)', 'barcode': '5012345678914', 'price': '6.50', 'stock': '4 left — Low', 'badge': '18+', 'isLow': true, 'image': 'https://images.unsplash.com/photo-1608270119061-464c23f2f51e?w=200'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Inventory & Offers', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                const SizedBox(height: 2),
                Text('Camden Express Off-Licence', style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
              ],
            ),
            ElevatedButton.icon(
              onPressed: controller.addNewItem,
              icon: const Icon(Icons.add, size: 18),
              label: const Text('Add', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.brandGreen,
                foregroundColor: AppColors.surfaceLight,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        TextField(
          decoration: InputDecoration(
            hintText: 'Search product or scan barcode...',
            prefixIcon: const Icon(Icons.qr_code_scanner, color: AppColors.brandGreen),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: AppColors.cardBorderLight)),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: AppColors.cardBorderLight)),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: AppColors.brandGreen, width: 1.5)),
            filled: true,
            fillColor: AppColors.cardBgLight,
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
          ),
        ),
        const SizedBox(height: 20),
        ...inventory.map((item) => Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surfaceLight,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: AppColors.borderLight),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 6, offset: const Offset(0, 2))],
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.network(
                      item['image'] as String,
                      width: 70,
                      height: 70,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        width: 70,
                        height: 70,
                        color: AppColors.cardBgLight,
                        child: const Icon(Icons.shopping_bag_outlined, color: AppColors.brandGreen),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(item['name'] as String, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppColors.textDark), maxLines: 1, overflow: TextOverflow.ellipsis),
                            ),
                            if ((item['badge'] as String).isNotEmpty) ...[
                              const SizedBox(width: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: item['badge'] == '18+' ? Colors.red.withValues(alpha: 0.15) : const Color(0xFFFFEED6),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  item['badge'] as String,
                                  style: TextStyle(
                                    color: item['badge'] == '18+' ? Colors.red : const Color(0xFFB45309),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 11,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text('${item['barcode']} • £${item['price']}', style: TextStyle(fontSize: 13, color: Colors.grey.shade600, fontWeight: FontWeight.w500)),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                          decoration: BoxDecoration(
                            color: (item['isLow'] as bool) ? const Color(0xFFFFEED6) : AppColors.registerInputBg,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            item['stock'] as String,
                            style: TextStyle(
                              color: (item['isLow'] as bool) ? const Color(0xFFB45309) : AppColors.brandGreen,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  (item['isLow'] as bool)
                      ? OutlinedButton(
                          onPressed: () => controller.restockItem(item['name'] as String),
                          style: OutlinedButton.styleFrom(
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                            side: const BorderSide(color: AppColors.borderLight),
                          ),
                          child: const Text('Restock', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                        )
                      : OutlinedButton(
                          onPressed: () => controller.editItem(item['name'] as String, item['price'] as String, '24'),
                          style: OutlinedButton.styleFrom(
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                            side: const BorderSide(color: AppColors.borderLight),
                          ),
                          child: const Text('Edit', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                        ),
                ],
              ),
            )),
      ],
    );
  }

  Widget _itemRow(String name, String price) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(child: Text(name, style: TextStyle(fontSize: 14, color: Colors.grey.shade800, fontWeight: FontWeight.w500), maxLines: 1, overflow: TextOverflow.ellipsis)),
          Text(price, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppColors.textDark)),
        ],
      ),
    );
  }

  Widget _buildNavItem(BuildContext context, {required IconData icon, required String label, required int index}) {
    final isSelected = controller.activeTab.value == index;
    if (isSelected) {
      return Container(
        width: 40,
        height: 40,
        decoration: const BoxDecoration(
          color: AppColors.brandGreen,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Icon(icon, color: AppColors.surfaceLight, size: 20),
        ),
      );
    } else {
      return InkWell(
        onTap: () => controller.changeTab(index),
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: Colors.grey.shade600, size: 20),
              const SizedBox(height: 2),
              Text(
                label,
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.grey.shade600),
              ),
            ],
          ),
        ),
      );
    }
  }
}
