import 'package:get/get.dart';
import 'package:multi_store/modules/customer/home/model/store_model.dart';

class OrdersController extends GetxController {
  RxList<OrderModel> orders = <OrderModel>[
    OrderModel(
      orderId: 'UK-8921',
      storeName: 'Londis Express - Camden High St',
      items: [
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
      ],
      totalAmount: 2.90,
      paymentMethod: 'Pay Online',
      status: 'Ready for Collection',
      timestamp: DateTime.now().subtract(const Duration(minutes: 15)),
    ),
    OrderModel(
      orderId: 'UK-8840',
      storeName: 'Costcutter Local - Manchester',
      items: [
        CartItem(
          product: ProductModel(
            id: 'p3',
            storeId: 'store_2',
            name: 'Stella Artois Lager Beer (4x440ml)',
            category: 'Liquor',
            price: 6.50,
            imageUrl: 'https://images.unsplash.com/photo-1535958636474-b021ee887b13?w=400',
            isAgeRestricted: true,
            description: 'Lager',
          ),
          quantity: 1,
        ),
      ],
      totalAmount: 6.50,
      paymentMethod: 'Pay at Store',
      status: 'Collected',
      timestamp: DateTime.now().subtract(const Duration(hours: 3)),
    ),
  ].obs;
}
