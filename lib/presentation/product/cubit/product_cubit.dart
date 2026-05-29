import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/get_products_usecase.dart';
import 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  final GetProductsUseCase getProductsUseCase;

  ProductCubit({required this.getProductsUseCase})
    : super(const ProductState());

  Future<void> fetchProducts() async {
    emit(state.copyWith(status: ProductStatus.loading));

    final result = await getProductsUseCase.call();

    result.fold(
      (error) =>
          emit(state.copyWith(status: ProductStatus.failure, message: error)),
      (productList) => emit(
        state.copyWith(status: ProductStatus.success, products: productList),
      ),
    );
  }
}
