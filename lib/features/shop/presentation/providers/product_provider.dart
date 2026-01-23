import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:http/http.dart' as http;
import 'package:shop_clean_api/features/shop/data/datasources/productremotedatasource.dart';
import 'package:shop_clean_api/features/shop/data/repositories/product_repo_imp.dart';
import 'package:shop_clean_api/features/shop/domain/repositories/product_repo.dart';
import 'package:shop_clean_api/features/shop/domain/usecases/get_products_uc.dart';

// Data Layer Imports

import '../../domain/entities/product.dart';
import '../../domain/entities/category.dart';

// --- 1. CORE DEPENDENCIES ---

final httpClientProvider = Provider((ref) => http.Client());

final remoteDataSourceProvider = Provider((ref) {
  return ProductRemoteDataSource(ref.read(httpClientProvider));
});

final productRepositoryProvider = Provider<ProductRepository>((ref) {
  return ProductRepositoryImpl(ref.read(remoteDataSourceProvider));
});

final getProductsUseCaseProvider = Provider((ref) {
  return GetProductsUseCase(ref.read(productRepositoryProvider));
});

// --- 2. CATEGORY PROVIDERS ---

// STATE: Which category is currently selected? (null = All)
final selectedCategoryProvider = StateProvider<int?>((ref) => null);

// DATA: Fetch the list of categories (for the tabs/chips)
final categoriesProvider = FutureProvider<List<Category>>((ref) async {
  // We access the datasource directly here for simplicity since it's a simple fetch
  final dataSource = ref.read(remoteDataSourceProvider);
  return await dataSource.getCategories();
});

// --- 3. PRODUCT LIST PROVIDER (THE SMART ONE) ---

final productsProvider = FutureProvider<List<Product>>((ref) async {
  // A. Get the UseCase
  final getProducts = ref.read(getProductsUseCaseProvider);

  // B. WATCH the selected category
  // This is the magic line. If 'selectedCategoryProvider' changes,
  // this whole function re-runs automatically.
  final selectedId = ref.watch(selectedCategoryProvider);

  // C. Fetch data using the ID (or null)
  return await getProducts( categoryId: selectedId);
});
