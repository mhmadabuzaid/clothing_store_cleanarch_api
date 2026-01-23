import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shop_clean_api/features/shop/presentation/widgets/category_widget.dart';
import '../providers/product_provider.dart';
import '../widgets/product_card.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch the products (This automatically updates when category changes)
    final productState = ref.watch(productsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Platzi Store")),
      body: Column(
        children: [
          // 1. The Category Selector (Top Bar)
          // We give it a fixed height via the SizedBox inside the widget itself
          const CategorySelector(),

          // 2. The Product Grid
          // We wrap it in Expanded so it takes all remaining space
          Expanded(
            child: productState.when(
              // A. SUCCESS: Show the Grid
              data: (products) {
                if (products.isEmpty) {
                  return const Center(child: Text("No products found here."));
                }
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

              // B. ERROR: Show Red Text
              error: (err, stack) => Center(
                child: Text(
                  "Error: $err",
                  style: const TextStyle(color: Colors.red),
                  textAlign: TextAlign.center,
                ),
              ),

              // C. LOADING: Show Spinner
              loading: () => const Center(child: CircularProgressIndicator()),
            ),
          ),
        ],
      ),
    );
  }
}
