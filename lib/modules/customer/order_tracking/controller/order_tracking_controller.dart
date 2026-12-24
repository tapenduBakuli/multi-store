import 'package:get/get.dart';
import '../../home/model/store_model.dart';
import '../../../../routes/routes.dart';

class OrderTrackingController extends GetxController {
  late OrderModel order;
  RxInt currentStep = 2.obs; // 0: Placed, 1: Preparing, 2: Ready for Collection, 3: Collected

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments is OrderModel) {
      order = Get.arguments;
      if (order.status == 'Ready for Collection') {
        currentStep.value = 2;
      } else if (order.status == 'Collected') {
        currentStep.value = 3;
      } else {
        currentStep.value = 1;
      }
    } else {
      order = OrderModel(
        orderId: 'UK-8921',
        storeName: 'Londis Express - Camden High St',
        items: [],
        totalAmount: 7.95,
        paymentMethod: 'Pay Online',
        status: 'Ready for Collection',
        timestamp: DateTime.now(),
      );
      currentStep.value = 2;
    }
  }

  void goToChat() {
    Get.toNamed(Routes.chat);
  }

  void goToHome() {
    Get.offAllNamed(Routes.home);
  }
}
