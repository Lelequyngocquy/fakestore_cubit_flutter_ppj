import '../../../domain/entities/product_entity.dart';

class CartState {
  final List<ProductEntity> items;

  const CartState({this.items = const []});

  // Hàm tiện ích để View gọi nhanh: kiểm tra xem item đã có trong giỏ chưa
  bool isItemInCart(int productId) {
    return items.any((item) => item.id == productId);
  }

  CartState copyWith({List<ProductEntity>? items}) {
    return CartState(items: items ?? this.items);
  }
}
