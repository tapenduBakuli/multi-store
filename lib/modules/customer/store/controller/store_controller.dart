import 'package:get/get.dart';
import 'package:multi_store/modules/customer/home/model/store_model.dart';
import 'package:multi_store/routes/routes.dart';
import 'package:multi_store/utils/image_utils/image_utils.dart';
import 'package:multi_store/utils/app_snackbar.dart';

class StoreController extends GetxController {
  late StoreModel store;
  RxList<ProductModel> products = <ProductModel>[].obs;
  RxList<CartItem> cartItems = <CartItem>[].obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments is StoreModel) {
      store = Get.arguments;
      loadProducts();
    }
  }

  void loadProducts() {
    products.value = [
      ProductModel(
        id: 'p1',
        storeId: store.id,
        name: 'Whole Milk (2 Pints - UK)',
        category: 'Groceries',
        price: 1.45,
        imageUrl: ImageUtils.productMilk,
        isAgeRestricted: false,
        description: 'Fresh UK farm pasteurized whole milk.',
      ),
      ProductModel(
        id: 'p2',
        storeId: store.id,
        name: 'Warburtons Toastie White Bread',
        category: 'Groceries',
        price: 1.35,
        imageUrl: ImageUtils.productBread,
        isAgeRestricted: false,
        description: 'Soft sliced white bread, 800g.',
      ),
      ProductModel(
        id: 'p3',
        storeId: store.id,
        name: 'Stella Artois Lager Beer (4x440ml)',
        category: 'Liquor',
        price: 6.50,
        imageUrl: ImageUtils.productBeer,
        isAgeRestricted: true,
        description: 'Premium European lager, 4.6% ABV. Age 18+ verification required.',
      ),
      ProductModel(
        id: 'p4',
        storeId: store.id,
        name: 'Lost Mary BM600 Disposable Vape',
        category: 'Tobacco & Vapes',
        price: 5.99,
        imageUrl: ImageUtils.productVape,
        isAgeRestricted: true,
        description: 'Blueberry raspberry disposable vape. Age 18+ verification required.',
      ),
      ProductModel(
        id: 'p5',
        storeId: store.id,
        name: 'National Lottery £2 Scratchcard',
        category: 'Lottery',
        price: 2.00,
        imageUrl: ImageUtils.productLottery,
        isAgeRestricted: true,
        description: 'Instant win scratch card. Age 18+ verification required.',
      ),
      ProductModel(
        id: 'p6',
        storeId: store.id,
        name: 'Walkers Crisps Ready Salted (6 Pack)',
        category: 'Soft Drinks & Snacks',
        price: 2.25,
        imageUrl: ImageUtils.productSnacks,
        isAgeRestricted: false,
        description: 'Classic British potato crisps.',
      ),
    ];
  }

  void selectProduct(ProductModel product) {
    Get.toNamed(Routes.productDetails, arguments: product);
  }

  int getProductQuantity(ProductModel product) {
    final index = cartItems.indexWhere((item) => item.product.id == product.id);
    if (index >= 0) {
      return cartItems[index].quantity;
    }
    return 0;
  }

  void incrementProduct(ProductModel product) {
    if (product.isAgeRestricted) {
      selectProduct(product);
      return;
    }

    final existingIndex = cartItems.indexWhere((item) => item.product.id == product.id);
    if (existingIndex >= 0) {
      cartItems[existingIndex].quantity++;
    } else {
      cartItems.add(CartItem(product: product));
    }
    cartItems.refresh();
    AppSnackbar.showSuccess('Added to Cart', '${product.name} added successfully');
  }

  void decrementProduct(ProductModel product) {
    final existingIndex = cartItems.indexWhere((item) => item.product.id == product.id);
    if (existingIndex >= 0) {
      if (cartItems[existingIndex].quantity > 1) {
        cartItems[existingIndex].quantity--;
      } else {
        cartItems.removeAt(existingIndex);
      }
      cartItems.refresh();
    }
  }

  void addToCart(ProductModel product) {
    incrementProduct(product);
  }

  void goToCart() {
    Get.toNamed(Routes.cart, arguments: cartItems);
  }
}
