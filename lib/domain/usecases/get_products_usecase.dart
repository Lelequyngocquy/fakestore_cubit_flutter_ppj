import 'package:dartz/dartz.dart';
import '../entities/product_entity.dart';
import '../interface/abstract_product_repository.dart';

class GetProductsUseCase {
  final AbstractProductRepository repository;

  GetProductsUseCase(this.repository);

  Future<Either<String, List<ProductEntity>>> call() async {
    return await repository.getProducts();
  }
}
