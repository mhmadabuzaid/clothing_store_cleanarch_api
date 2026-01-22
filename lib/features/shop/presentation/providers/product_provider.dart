import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:shop_clean_api/features/shop/data/datasources/productremotedatasource.dart';
import 'package:shop_clean_api/features/shop/data/repositories/product_repo_imp.dart';
import 'package:shop_clean_api/features/shop/domain/repositories/product_repo.dart';
import 'package:shop_clean_api/features/shop/domain/usecases/get_products_uc.dart';

import '../../domain/entities/product.dart';

// 1. External Dependencies (HTTP Client)
final httpClientProvider = Provider((ref) => http.Client());

// 2. Data Layer Providers
final remoteDataSourceProvider = Provider((ref) {
  return ProductRemoteDataSource(ref.read(httpClientProvider));
});

final productRepositoryProvider = Provider<ProductRepository>((ref) {
  return ProductRepositoryImpl(ref.read(remoteDataSourceProvider));
});

// 3. Domain Layer Providers (Use Cases)
final getProductsUseCaseProvider = Provider((ref) {
  return GetProductsUseCase(ref.read(productRepositoryProvider));
});

// 4. Presentation Provider (The one the UI watches)
// We use FutureProvider because we are just fetching data once.
final productsProvider = FutureProvider<List<Product>>((ref) async {
  final getProducts = ref.read(getProductsUseCaseProvider);
  return await getProducts();
});
