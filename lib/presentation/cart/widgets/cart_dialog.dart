import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/cart_cubit.dart';
import '../cubit/cart_state.dart';

void showCartDialog(BuildContext context) {
  final cartCubit = context.read<CartCubit>();
  showDialog(
    context: context,
    builder: (BuildContext dialogContext) {
      // 1. TRUYỀN CUBIT VÀO TRONG DIALOG
      return BlocProvider.value(
        value: cartCubit,
        child: Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            width: double.maxFinite, // Ép dialog bung rộng ra một chút
            constraints: const BoxConstraints(maxWidth: 400, maxHeight: 600),
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const Text(
                  'Giỏ hàng của bạn',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const Divider(),

                // 2. LẮNG NGHE STATE ĐỂ VẼ DANH SÁCH GIỎ HÀNG
                Expanded(
                  child: BlocBuilder<CartCubit, CartState>(
                    builder: (context, state) {
                      if (state.items.isEmpty) {
                        return const Center(
                          child: Text('Giỏ hàng đang trống!'),
                        );
                      }

                      // Dùng ListView để liệt kê sản phẩm
                      return ListView.builder(
                        itemCount: state.items.length,
                        itemBuilder: (context, index) {
                          final item = state.items[index];
                          return ListTile(
                            leading: Image.network(
                              item.image,
                              width: 50,
                              height: 50,
                            ),
                            title: Text(
                              item.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            subtitle: Text('\$${item.price}'),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () {
                                // Tái sử dụng hàm toggle đã viết ở bài trước để xóa item
                                cartCubit.toggleCartItem(item);
                              },
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),

                // (Chỗ này có thể làm nút Thanh toán sau này)
              ],
            ),
          ),
        ),
      );
    },
  );
}
