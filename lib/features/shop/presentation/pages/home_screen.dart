import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/product_provider.dart';
import '../widgets/product_card.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch the provider (Automatic Loading/Error handling)
    final productState = ref.watch(productsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Store")),
      body: productState.when(
        // 1. DATA STATE (Success)
        data: (products) {
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, // 2 items per row
              childAspectRatio: 0.7, // Taller cards
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemCount: products.length,
            itemBuilder: (context, index) {
              return ProductCard(product: products[index]);
            },
          );
        },
        // 2. ERROR STATE
        error: (err, stack) => Center(child: Text("Error: $err")),
        // 3. LOADING STATE
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
