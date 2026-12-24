import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/home_controller.dart';
import 'tablet/home_tablet_view.dart';
import 'package:multi_store/device_manager/device_manager.dart';
import 'package:multi_store/utils/colors/app_colors.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    if (DeviceManager.isTablet(size.width)) {
      return const HomeTabletView();
    }

    final categories = ['All Stores', 'Hot Offers', 'Open 24/7', 'Under 15 min'];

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
                  // Top Header: Address & Notification bell
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: controller.openAddressDrawer,
                        child: Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: const BoxDecoration(
                                color: AppColors.brandGreen,
                                shape: BoxShape.circle,
                              ),
                              child: const Center(
                                child: Icon(Icons.location_on_outlined, color: AppColors.surfaceLight, size: 22),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'COLLECT NEAR',
                                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey.shade500, letterSpacing: 0.8),
                                ),
                                const SizedBox(height: 2),
                                Row(
                                  children: [
                                    Obx(() => Text(
                                          controller.currentAddress.value,
                                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppColors.textDark),
                                        )),
                                    const SizedBox(width: 4),
                                    const Icon(Icons.keyboard_arrow_down, size: 18, color: AppColors.brandGreen),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Stack(
                        children: [
                          IconButton(
                            onPressed: controller.goToNotifications,
                            icon: const Icon(Icons.notifications_outlined, size: 24),
                            style: IconButton.styleFrom(
                              backgroundColor: AppColors.cardBgLight,
                              shape: const CircleBorder(),
                            ),
                          ),
                          Positioned(
                            top: 8,
                            right: 8,
                            child: Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  // What would you like to collect? Card
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: AppColors.cardBgLight,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: AppColors.cardBorderLight),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'What would you like to collect?',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.brandGreenDark),
                        ),
                        const SizedBox(height: 14),
                        Container(
                          decoration: BoxDecoration(
                            color: AppColors.surfaceLight,
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(color: AppColors.borderLight),
                          ),
                          child: Row(
                            children: [
                              const SizedBox(width: 16),
                              Expanded(
                                child: TextField(
                                  decoration: InputDecoration(
                                    hintText: 'Search stores, offers, groceries...',
                                    hintStyle: TextStyle(fontSize: 13, color: Colors.grey.shade400),
                                    border: InputBorder.none,
                                    isDense: true,
                                  ),
                                ),
                              ),
                              Container(
                                margin: const EdgeInsets.all(4),
                                width: 44,
                                height: 44,
                                decoration: const BoxDecoration(
                                  color: AppColors.brandGreen,
                                  shape: BoxShape.circle,
                                ),
                                child: const Center(
                                  child: Icon(Icons.search, color: AppColors.surfaceLight, size: 20),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Filter Chips row
                  SizedBox(
                    height: 40,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: categories.length,
                      itemBuilder: (context, index) {
                        final cat = categories[index];
                        return Obx(() {
                          final isSelected = controller.selectedCategory.value == cat;
                          return Container(
                            margin: const EdgeInsets.only(right: 10),
                            child: ActionChip(
                              label: Text(
                                cat,
                                style: TextStyle(
                                  color: isSelected ? AppColors.surfaceLight : AppColors.brandGreenDark,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                              backgroundColor: isSelected ? const Color(0xFFD9531E) : AppColors.cardBgLight,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25),
                                side: BorderSide(color: isSelected ? const Color(0xFFD9531E) : AppColors.cardBorderLight),
                              ),
                              onPressed: () => controller.selectedCategory.value = cat,
                            ),
                          );
                        });
                      },
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Participating Stores Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Participating Stores',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textDark),
                      ),
                      Text(
                        '3 nearby',
                        style: TextStyle(fontSize: 13, color: Colors.grey.shade500, fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  // Stores List
                  Obx(() => Column(
                        children: controller.stores.map((store) {
                          return Container(
                            margin: const EdgeInsets.only(bottom: 20),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceLight,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: AppColors.borderLight),
                              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 3))],
                            ),
                            child: InkWell(
                              onTap: () => controller.selectStore(store),
                              borderRadius: BorderRadius.circular(20),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Store Banner Image with overlay badges
                                  Stack(
                                    children: [
                                      ClipRRect(
                                        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                                        child: Image.network(
                                          store.imageUrl,
                                          height: 160,
                                          width: double.infinity,
                                          fit: BoxFit.cover,
                                          errorBuilder: (context, error, stackTrace) => Container(
                                            height: 160,
                                            width: double.infinity,
                                            color: AppColors.cardBgLight,
                                            child: const Center(
                                              child: Icon(Icons.storefront, size: 50, color: AppColors.brandGreen),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        top: 12,
                                        left: 12,
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                          decoration: BoxDecoration(
                                            color: AppColors.containerLightRed,
                                            borderRadius: BorderRadius.circular(20),
                                          ),
                                          child: const Text(
                                            '4 Offers Today',
                                            style: TextStyle(color: AppColors.shopkeeperText, fontWeight: FontWeight.bold, fontSize: 11),
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        top: 12,
                                        right: 12,
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                          decoration: BoxDecoration(
                                            color: AppColors.surfaceLight,
                                            borderRadius: BorderRadius.circular(20),
                                          ),
                                          child: const Text(
                                            '12 min prep',
                                            style: TextStyle(color: AppColors.textDark, fontWeight: FontWeight.bold, fontSize: 11),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  // Store Details
                                  Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Text(
                                                store.name,
                                                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textDark),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                            Row(
                                              children: [
                                                const Icon(Icons.star, size: 16, color: Colors.amber),
                                                const SizedBox(width: 4),
                                                Text('${store.rating}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                                              ],
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          '${store.address} • ${store.distance}',
                                          style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        const Divider(height: 20, color: AppColors.dividerLight),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Container(
                                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                              decoration: BoxDecoration(
                                                color: AppColors.cardBgLight,
                                                borderRadius: BorderRadius.circular(8),
                                              ),
                                              child: const Text(
                                                'Open Now • Free Collect',
                                                style: TextStyle(color: AppColors.brandGreenDark, fontWeight: FontWeight.bold, fontSize: 12),
                                              ),
                                            ),
                                            Row(
                                              children: [
                                                const Text(
                                                  'Shop Store',
                                                  style: TextStyle(color: AppColors.brandGreenDark, fontWeight: FontWeight.bold, fontSize: 13),
                                                ),
                                                const SizedBox(width: 4),
                                                const Icon(Icons.arrow_forward, size: 14, color: AppColors.brandGreenDark),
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
                        }).toList(),
                      )),
                ],
              ),
            ),

            // Floating Custom Bottom Navigation Bar
            Positioned(
              bottom: 0,
              left: 24,
              right: 24,
              child: Center(
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 400),
                  padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceLight,
                    borderRadius: BorderRadius.circular(40),
                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 16, offset: const Offset(0, 4))],
                    border: Border.all(color: AppColors.borderLight),
                  ),
                  child: Obx(() => Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildNavItem(context, icon: Icons.storefront, label: 'Store', index: 0),
                          _buildNavItem(context, icon: Icons.receipt_long_outlined, label: 'Orders', index: 1),
                          _buildNavItem(context, icon: Icons.notifications_none, label: 'Alerts', index: 2),
                          _buildNavItem(context, icon: Icons.person_outline, label: 'Profile', index: 3),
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

  Widget _buildNavItem(BuildContext context, {required IconData icon, required String label, required int index}) {
    final isSelected = controller.currentBottomNavIndex.value == index;
    if (isSelected) {
      return Container(
        width: 40,
        height: 40,
        decoration: const BoxDecoration(
          color: AppColors.brandGreen,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Icon(icon, color: AppColors.surfaceLight, size: 22),
        ),
      );
    } else {
      return InkWell(
        onTap: () => controller.changeBottomNav(index),
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: Colors.grey.shade600, size: 22),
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
