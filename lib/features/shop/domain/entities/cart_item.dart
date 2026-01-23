import 'package:shop_clean_api/features/shop/domain/entities/product.dart';


class CartItem {
  final Product product;
  final int quantity;

  CartItem({required this.product, this.quantity = 1});

  // Helper to create a new copy with different quantity
  CartItem copyWith({int? quantity}) {
    return CartItem(product: product, quantity: quantity ?? this.quantity);
  }
}
