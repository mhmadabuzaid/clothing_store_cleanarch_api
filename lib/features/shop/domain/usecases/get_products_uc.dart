import 'package:shop_clean_api/features/shop/domain/entities/product.dart';
import 'package:shop_clean_api/features/shop/domain/repositories/product_repo.dart';

class GetProductsUseCase {
  final ProductRepository repository;

  GetProductsUseCase(this.repository);

  // Change: Add optional argument
  Future<List<Product>> call({int? categoryId}) {
    return repository.getProducts(categoryId: categoryId);
  }
}
