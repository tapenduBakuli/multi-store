import 'package:get/get.dart';
import 'package:multi_store/utils/app_snackbar.dart';
import 'package:multi_store/routes/routes.dart';

class ShopkeeperController extends GetxController {
  RxInt activeTab = 0.obs; // 0 = Orders, 1 = History, 2 = Inventory
  RxInt incomingSubTab = 0.obs; // 0 = Incoming, 1 = Ready

  void changeTab(int index) {
    activeTab.value = index;
  }

  void updateOrderStatus(String orderId, String newStatus) {
    AppSnackbar.showSuccess('Order Updated', 'Order #$orderId status changed to $newStatus');
  }

  void printReceipt(String orderId) {
    AppSnackbar.showSuccess('Thermal Printer Connected', 'Printing receipt and Collection ID #$orderId via Bluetooth/USB printer...');
  }

  void markReady(String orderId) {
    AppSnackbar.showSuccess('Order Marked Ready', 'Order #$orderId is now ready for customer collection.');
  }

  void startPacking(String orderId) {
    AppSnackbar.showSuccess('Packing Started', 'Order #$orderId marked as Being Prepared.');
  }

  void reprintOrder(String orderId) {
    AppSnackbar.showSuccess('Reprinting Receipt', 'Reprinting receipt for order #$orderId...');
  }

  void editItem(String name, String price, String stock) {
    Get.toNamed(Routes.editInventory, arguments: {
      'name': name,
      'price': price,
      'stock': stock,
      'isAgeRestricted': name.contains('18+') || name.contains('Lager') || name.contains('Vape'),
    });
  }

  void restockItem(String itemName) {
    AppSnackbar.showSuccess('Restock Initiated', 'Restock order placed for $itemName');
  }

  void addNewItem() {
    Get.toNamed(Routes.addInventory);
  }

  void logout() {
    Get.offAllNamed(Routes.login);
  }
}
