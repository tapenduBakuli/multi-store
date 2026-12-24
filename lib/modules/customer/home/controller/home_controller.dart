import 'package:get/get.dart';
import '../model/store_model.dart';
import 'package:multi_store/routes/routes.dart';
import 'package:multi_store/utils/image_utils/image_utils.dart';

class HomeController extends GetxController {
  RxList<StoreModel> stores = <StoreModel>[
    StoreModel(
      id: 'store_1',
      name: 'Londis Express - Camden High St',
      address: '142 Camden High St, London NW1 0NE',
      distance: '0.4 miles away',
      rating: 4.8,
      imageUrl: ImageUtils.storePlaceholder,
      isOpen: true,
    ),
    StoreModel(
      id: 'store_2',
      name: 'Costcutter Local - Manchester',
      address: '88 Market Street, Manchester M1 1PW',
      distance: '1.2 miles away',
      rating: 4.6,
      imageUrl: ImageUtils.storePlaceholder,
      isOpen: true,
    ),
    StoreModel(
      id: 'store_3',
      name: 'Budgens - Birmingham Central',
      address: '25 Corporation St, Birmingham B2 4LS',
      distance: '2.0 miles away',
      rating: 4.5,
      imageUrl: ImageUtils.storePlaceholder,
      isOpen: true,
    ),
    StoreModel(
      id: 'store_4',
      name: 'Premier Convenience - Edinburgh',
      address: '12 Rose Street, Edinburgh EH2 2PR',
      distance: '3.5 miles away',
      rating: 4.9,
      imageUrl: ImageUtils.storePlaceholder,
      isOpen: true,
    ),
  ].obs;

  RxString selectedCategory = 'all'.obs;

  void selectStore(StoreModel store) {
    Get.toNamed(Routes.storeDetails, arguments: store);
  }

  void goToCart() {
    Get.toNamed(Routes.cart);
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

  void logout() {
    Get.offAllNamed(Routes.login);
  }
}
