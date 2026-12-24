import 'package:get/get.dart';
import '../controller/shopkeeper_controller.dart';
import '../controller/edit_inventory_controller.dart';
import '../controller/add_inventory_controller.dart';

class ShopkeeperBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ShopkeeperController>(() => ShopkeeperController());
    Get.lazyPut<EditInventoryController>(() => EditInventoryController());
    Get.lazyPut<AddInventoryController>(() => AddInventoryController());
  }
}
