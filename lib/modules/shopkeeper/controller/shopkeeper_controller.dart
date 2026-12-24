import 'package:get/get.dart';
import 'package:multi_store/utils/app_snackbar.dart';

class ShopkeeperController extends GetxController {
  RxInt activeTab = 0.obs; // 0 = Incoming Orders, 1 = Order History, 2 = Inventory

  void updateOrderStatus(String orderId, String newStatus) {
    AppSnackbar.showSuccess('Order Updated', 'Order #$orderId status changed to $newStatus');
  }

  void printReceipt(String orderId) {
    AppSnackbar.showSuccess('Thermal Printer Connected', 'Printing receipt and Collection ID #$orderId via Bluetooth/USB printer...');
  }
}
