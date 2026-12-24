import 'package:get/get.dart';
import 'package:multi_store/modules/customer/home/model/store_model.dart';
import 'package:multi_store/routes/routes.dart';
import 'package:multi_store/utils/app_snackbar.dart';

class CartController extends GetxController {
  RxList<CartItem> cartItems = <CartItem>[].obs;
  RxString paymentMethod = 'online'.obs; // online or pay_at_store

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments is List<CartItem>) {
      cartItems.value = Get.arguments;
    } else {
      cartItems.value = [
        CartItem(
          product: ProductModel(
            id: 'p1',
            storeId: 'store_1',
            name: 'Whole Milk (2 Pints - UK)',
            category: 'Groceries',
            price: 1.45,
            imageUrl: 'https://images.unsplash.com/photo-1550583724-b2692b85b150?w=400',
            isAgeRestricted: false,
            description: 'Fresh UK milk',
          ),
          quantity: 2,
        ),
        CartItem(
          product: ProductModel(
            id: 'p3',
            storeId: 'store_1',
            name: 'Stella Artois Lager Beer (4x440ml)',
            category: 'Liquor',
            price: 6.50,
            imageUrl: 'https://images.unsplash.com/photo-1535958636474-b021ee887b13?w=400',
            isAgeRestricted: true,
            description: 'Lager beer 4.6%',
          ),
          quantity: 1,
        ),
      ];
    }
  }

  double get subtotal => cartItems.fold(0, (sum, item) => sum + item.total);
  double get total => subtotal;

  void increaseQty(int index) {
    cartItems[index].quantity++;
    cartItems.refresh();
  }

  void decreaseQty(int index) {
    if (cartItems[index].quantity > 1) {
      cartItems[index].quantity--;
      cartItems.refresh();
    } else {
      cartItems.removeAt(index);
    }
  }

  void placeOrder() {
    if (cartItems.isEmpty) {
      AppSnackbar.showError('Cart is Empty', 'Please add items before placing an order.');
      return;
    }
    AppSnackbar.showSuccess('Order Placed Successfully!', 'Your Click & Collect order has been sent to Londis Express. Collection ID: #UK-8921');
    Get.toNamed(Routes.orders);
  }
}
