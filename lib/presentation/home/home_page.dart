import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_products_usecase.dart';
import '../cart/cubit/cart_cubit.dart';
import '../cart/cubit/cart_state.dart';
import '../cart/widgets/cart_dialog.dart';
import '../product/cubit/product_cubit.dart';
import '../product/views/product_page.dart';

class HomePage extends StatelessWidget {
  // get usecase from main because we will need it to create ProductCubit when we navigate to ProductPage
  final GetProductsUseCase getProductsUseCase;

  const HomePage({super.key, required this.getProductsUseCase});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Trang Chủ'),
        actions: [
          // Cart buton get Cubit from main since we provided it there
          BlocBuilder<CartCubit, CartState>(
            builder: (context, state) {
              return IconButton(
                onPressed: () => showCartDialog(context),
                icon: Badge(
                  label: Text('${state.items.length}'),
                  isLabelVisible: state.items.isNotEmpty,
                  child: const Icon(Icons.shopping_cart),
                ),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Center(
        child: Container(
          // 1. Tạo hiệu ứng thị giác (Màu Gradient và Đổ bóng lơ lửng)
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Colors.deepPurpleAccent, Colors.indigo],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(30), // Bo tròn toàn bộ như FAB
            boxShadow: [
              BoxShadow(
                color: Colors.deepPurple.withValues(
                  alpha: 0.5,
                ), // Bóng đồng màu với nút
                blurRadius: 15, // Độ nhòe của bóng
                offset: const Offset(0, 8), // Đẩy bóng chéo xuống dưới
              ),
            ],
          ),
          // 2. Bọc Material trong suốt để InkWell có thể hiển thị hiệu ứng sóng
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(
                30,
              ), // Phải trùng khớp với viền Container
              splashColor: Colors.white.withValues(
                alpha: 0.3,
              ), // Màu gợn sóng khi nhấn
              highlightColor: Colors.white.withValues(
                alpha: 0.1,
              ), // Màu nền khi giữ tay
              onTap: () {
                // Giữ nguyên logic Navigation chuyển trang và khởi tạo Cubit của bạn
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => BlocProvider(
                      create: (context) =>
                          ProductCubit(getProductsUseCase: getProductsUseCase),
                      child: const ProductPage(),
                    ),
                  ),
                );
              },
              // 3. Nội dung bên trong nút
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 16,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min, // Để nút ôm sát nội dung
                  children: const [
                    Icon(
                      Icons
                          .storefront_rounded, // Dùng icon bo tròn cho hiện đại
                      color: Colors.white,
                      size: 28,
                    ),
                    SizedBox(width: 12),
                    Text(
                      'Vào Cửa Hàng',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        letterSpacing:
                            0.5, // Chữ cách nhau một chút cho sang trọng
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
