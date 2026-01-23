import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shop_clean_api/features/shop/domain/entities/product.dart';
import '../../domain/entities/cart_item.dart';

// The Logic Class
class CartNotifier extends Notifier<List<CartItem>> {
  @override
  List<CartItem> build() {
    return []; // Start with empty cart
  }

  // Action: Add Item
  void addToCart(Product product) {
    // 1. Check if product is already in cart
    final exists = state.indexWhere((item) => item.product.id == product.id);

    if (exists != -1) {
      // 2. If yes, just increase quantity
      // (We have to create a new list because Riverpod state is immutable)
      final oldItem = state[exists];
      final newItem = oldItem.copyWith(quantity: oldItem.quantity + 1);

      final newState = [...state]; // Copy list
      newState[exists] = newItem; // Replace item
      state = newState; // Update state
    } else {
      // 3. If no, add as new item
      state = [...state, CartItem(product: product)];
    }
  }

  // Action: Remove Item
  void removeFromCart(Product product) {
    state = state.where((item) => item.product.id != product.id).toList();
  }

  // Action: Clear Cart
  void clearCart() {
    state = [];
  }
}

// The Provider
final cartProvider = NotifierProvider<CartNotifier, List<CartItem>>(() {
  return CartNotifier();
});

// Bonus: A Provider that calculates Total Price automatically!
final cartTotalProvider = Provider<double>((ref) {
  final cart = ref.watch(cartProvider);
  double total = 0;
  for (var item in cart) {
    total += item.product.price * item.quantity;
  }
  return total;
});
