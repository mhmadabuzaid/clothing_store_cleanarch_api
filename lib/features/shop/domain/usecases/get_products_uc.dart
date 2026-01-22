import 'package:shop_clean_api/features/shop/domain/repositories/product_repo.dart';

import '../entities/product.dart';

class GetProductsUseCase {
  final ProductRepository repository;

  GetProductsUseCase(this.repository);

  Future<List<Product>> call() {
    return repository.getProducts();
  }
}
