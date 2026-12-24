class StoreModel {
  final String id;
  final String name;
  final String address;
  final String distance;
  final double rating;
  final String imageUrl;
  final bool isOpen;

  StoreModel({
    required this.id,
    required this.name,
    required this.address,
    required this.distance,
    required this.rating,
    required this.imageUrl,
    required this.isOpen,
  });
}

class ProductModel {
  final String id;
  final String storeId;
  final String name;
  final String category;
  final double price;
  final String imageUrl;
  final bool isAgeRestricted; // alcohol, tobacco, vape, lottery
  final String description;
  int stockCount;

  ProductModel({
    required this.id,
    required this.storeId,
    required this.name,
    required this.category,
    required this.price,
    required this.imageUrl,
    required this.isAgeRestricted,
    required this.description,
    this.stockCount = 25,
  });
}

class CartItem {
  final ProductModel product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});

  double get total => product.price * quantity;
}

class OrderModel {
  final String orderId;
  final String storeName;
  final List<CartItem> items;
  final double totalAmount;
  final String paymentMethod;
  String status; // Received, Being Prepared, Ready for Collection, Collected
  final DateTime timestamp;

  OrderModel({
    required this.orderId,
    required this.storeName,
    required this.items,
    required this.totalAmount,
    required this.paymentMethod,
    required this.status,
    required this.timestamp,
  });
}
