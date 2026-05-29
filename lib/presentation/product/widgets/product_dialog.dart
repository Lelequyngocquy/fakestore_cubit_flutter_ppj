import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/product_entity.dart';
import '../../cart/cubit/cart_cubit.dart';
import '../../cart/cubit/cart_state.dart';

void showProductDialog(BuildContext context, ProductEntity product) {
  showDialog(
    context: context,
    // Cho phép bấm ra ngoài vùng tối (overlay) để đóng dialog
    barrierDismissible: true,
    builder: (BuildContext dialogContext) {
      // Dùng BlocProvider.value để truyền cái CartCubit từ page vào bên trong Dialog
      return BlocProvider.value(
        value: context.read<CartCubit>(),
        child: Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          elevation: 10,
          backgroundColor: Colors.white,
          // Bọc nội dung bằng constraints để nó không quá to trên màn hình lớn
          child: Container(
            constraints: const BoxConstraints(maxWidth: 400, maxHeight: 500),
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min, // Tự co giãn theo nội dung
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Nút X (Đóng) ở góc phải
                Align(
                  alignment: Alignment.topRight,
                  child: IconButton(
                    icon: const Icon(Icons.close, color: Colors.grey),
                    onPressed: () => Navigator.of(dialogContext).pop(),
                  ),
                ),

                // Ảnh phóng to
                Expanded(
                  child: Image.network(product.image, fit: BoxFit.contain),
                ),
                const SizedBox(height: 16),

                // Tên sản phẩm
                Text(
                  product.title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),

                // Giá
                Text(
                  '\$${product.price}',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.indigo,
                  ),
                ),
                const SizedBox(height: 24),

                // Nút Add/Remove (Được bọc bởi BlocBuilder để tự động đổi màu/text)
                BlocBuilder<CartCubit, CartState>(
                  builder: (context, state) {
                    final isInCart = state.isItemInCart(product.id);

                    return SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          // Đổi màu: Đỏ (Remove) hoặc Xanh (Add)
                          backgroundColor: isInCart
                              ? Colors.redAccent
                              : Colors.indigo,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        icon: Icon(
                          isInCart
                              ? Icons.remove_shopping_cart
                              : Icons.add_shopping_cart,
                        ),
                        label: Text(
                          isInCart ? 'Remove from Cart' : 'Add to Cart',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        onPressed: () {
                          // Kích hoạt Action
                          context.read<CartCubit>().toggleCartItem(product);
                        },
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
