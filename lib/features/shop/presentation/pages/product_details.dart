import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart'; // 1. REQUIRED for ConsumerWidget
import 'package:shop_clean_api/features/shop/presentation/providers/cart_provider.dart';
import 'package:shop_clean_api/features/shop/presentation/pages/cart_screen.dart';
import '../../domain/entities/product.dart';

// 3. Change StatelessWidget -> ConsumerWidget
class ProductDetailPage extends ConsumerWidget {
  final Product product;

  const ProductDetailPage({super.key, required this.product});

  @override
  // 4. Add 'WidgetRef ref' to the build method
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: Text(product.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CartPage()),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. BIG IMAGE
            Image.network(
              product.imageUrl,
              height: 300,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (c, e, s) =>
                  Container(height: 300, color: Colors.grey),
            ),

            const SizedBox(height: 16),

            // 2. TITLE & PRICE
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "\$${product.price}",
                    style: const TextStyle(
                      fontSize: 20,
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // 3. DESCRIPTION
                  const Text(
                    "Description",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    product.description,
                    style: const TextStyle(fontSize: 16, height: 1.5),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // 5. NOW THIS WORKS (because we have 'ref')
          ref.read(cartProvider.notifier).addToCart(product);

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Added to cart!"),
              duration: Duration(seconds: 1),
            ),
          );
        },
        label: const Text("Add to Cart"),
        icon: const Icon(Icons.add_shopping_cart),
      ),
    );
  }
}
