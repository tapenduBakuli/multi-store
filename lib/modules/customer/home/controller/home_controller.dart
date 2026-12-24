import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../model/store_model.dart';
import 'package:multi_store/routes/routes.dart';
import 'package:multi_store/utils/colors/app_colors.dart';
import 'package:multi_store/utils/app_snackbar.dart';

class HomeController extends GetxController {
  RxList<StoreModel> stores = <StoreModel>[
    StoreModel(
      id: 'store_1',
      name: 'Camden Express Off-Licence',
      address: '142 Camden High St, NW1 ONE',
      distance: '0.3 mi away',
      rating: 4.8,
      imageUrl: 'https://images.unsplash.com/photo-1578916171728-46686eac8d58?w=600',
      isOpen: true,
    ),
    StoreModel(
      id: 'store_2',
      name: 'Kentish Town Corner Shop',
      address: '88 Kentish Town Rd, NW1 9NY',
      distance: '0.7 mi away',
      rating: 4.6,
      imageUrl: 'https://images.unsplash.com/photo-1604719312566-8912e9227c6a?w=600',
      isOpen: true,
    ),
    StoreModel(
      id: 'store_3',
      name: 'Chalk Farm News & Wine',
      address: '24 Chalk Farm Rd, NW1 8AG',
      distance: '1.1 mi away',
      rating: 4.7,
      imageUrl: 'https://images.unsplash.com/photo-1550989460-0adf9ea622e2?w=600',
      isOpen: true,
    ),
  ].obs;

  RxString selectedCategory = 'All Stores'.obs;
  RxInt currentBottomNavIndex = 0.obs;

  RxString currentAddress = 'Camden High St, NW1 8NP'.obs;
  RxList<String> savedAddresses = <String>[
    'Camden High St, NW1 8NP',
    '88 Market Street, M1 1PW',
    '25 Corporation St, B2 4LS',
  ].obs;

  final newAddressController = TextEditingController();

  void changeBottomNav(int index) {
    currentBottomNavIndex.value = index;
    if (index == 1) {
      Get.toNamed(Routes.orders);
    } else if (index == 2) {
      Get.toNamed(Routes.notification);
    } else if (index == 3) {
      Get.toNamed(Routes.profile);
    }
  }

  void selectStore(StoreModel store) {
    Get.toNamed(Routes.storeDetails, arguments: store);
  }

  void goToOrders() {
    Get.toNamed(Routes.orders);
  }

  void goToProfile() {
    Get.toNamed(Routes.profile);
  }

  void goToNotifications() {
    Get.toNamed(Routes.notification);
  }

  void openAddressDrawer() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Theme.of(Get.context!).cardColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Delivery & Collection Addresses', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                IconButton(icon: const Icon(Icons.close), onPressed: () => Get.back()),
              ],
            ),
            const SizedBox(height: 12),
            Obx(() => Column(
                  children: List.generate(savedAddresses.length, (index) {
                    final addr = savedAddresses[index];
                    final isSelected = currentAddress.value == addr;
                    return ListTile(
                      leading: Icon(Icons.location_on, color: isSelected ? AppColors.brandGreen : Colors.grey),
                      title: Text(addr, style: TextStyle(fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
                      trailing: isSelected ? const Icon(Icons.check, color: AppColors.brandGreen) : null,
                      onTap: () {
                        currentAddress.value = addr;
                        Get.back();
                        AppSnackbar.showSuccess('Location Updated', 'Collection address set to $addr');
                      },
                    );
                  }),
                )),
            const Divider(),
            const SizedBox(height: 8),
            TextField(
              controller: newAddressController,
              decoration: InputDecoration(
                hintText: 'Add new address / UK postcode...',
                prefixIcon: const Icon(Icons.add_location, color: AppColors.brandGreen),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                filled: true,
                fillColor: AppColors.registerInputBg,
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                if (newAddressController.text.trim().isNotEmpty) {
                  savedAddresses.add(newAddressController.text.trim());
                  currentAddress.value = newAddressController.text.trim();
                  newAddressController.clear();
                  Get.back();
                  AppSnackbar.showSuccess('Address Added', 'New address added and selected.');
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.brandGreen,
                foregroundColor: AppColors.surfaceLight,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: const Text('Add & Set Address', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }

  void goToCart() {
    Get.toNamed(Routes.cart);
  }

  void logout() {
    Get.offAllNamed(Routes.login);
  }
}
