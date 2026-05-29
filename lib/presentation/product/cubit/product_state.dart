import '../../../domain/entities/product_entity.dart';

enum ProductStatus { initial, loading, success, failure }

class ProductState {
  final ProductStatus status;
  final List<ProductEntity> products;
  final String message;

  const ProductState({
    this.status = ProductStatus.initial,
    this.products = const [],
    this.message = '',
  });

  ProductState copyWith({
    ProductStatus? status,
    List<ProductEntity>? products,
    String? message,
  }) {
    return ProductState(
      status: status ?? this.status,
      products: products ?? this.products,
      message: message ?? this.message,
    );
  }
}
