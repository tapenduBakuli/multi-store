import 'package:get/get.dart';
import 'package:multi_store/modules/customer/home/model/store_model.dart';
import 'package:multi_store/utils/app_snackbar.dart';

class ProductController extends GetxController {
  late ProductModel product;
  RxBool isAgeConfirmed = false.obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments is ProductModel) {
      product = Get.arguments;
    }
  }

  void confirmAgeAndAddToCart() {
    if (product.isAgeRestricted && !isAgeConfirmed.value) {
      AppSnackbar.showError('Age Verification Required', 'Please confirm you are 18+ and verify ID before adding age-restricted items.');
      return;
    }

    AppSnackbar.showSuccess('Added to Cart', '${product.name} added successfully');
    Get.back();
  }
}
