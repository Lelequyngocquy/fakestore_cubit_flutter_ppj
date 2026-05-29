import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/product_entity.dart';
import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(const CartState());

  // Chỉ cần 1 hàm toggle cho cả Add và Remove
  void toggleCartItem(ProductEntity product) {
    // Dùng .toList() để copy danh sách
    final currentItems = state.items.toList();
    final isExist = currentItems.any((item) => item.id == product.id);

    if (isExist) {
      currentItems.removeWhere((item) => item.id == product.id);
    } else {
      currentItems.add(product);
    }

    emit(state.copyWith(items: currentItems));
  }
}
