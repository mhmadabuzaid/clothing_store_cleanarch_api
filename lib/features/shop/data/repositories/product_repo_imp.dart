import 'package:shop_clean_api/features/shop/data/datasources/productremotedatasource.dart';
import 'package:shop_clean_api/features/shop/domain/repositories/product_repo.dart';

import '../../domain/entities/product.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;

  ProductRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<Product>> getProducts({int? categoryId}) async {
    return await remoteDataSource.getAllProducts(categoryId: categoryId);
  }
}
