import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'data/repositories/product_repository_impl.dart';
import 'presentation/product/cubit/product_cubit.dart';
import 'presentation/product/views/product_page.dart';
import 'domain/usecases/get_products_usecase.dart';

import 'presentation/cart/cubit/cart_cubit.dart';

void main() {
  final productRepository = ProductRepositoryImpl();
  final getProductsUseCase = GetProductsUseCase(productRepository);
  runApp(MyApp(getProductsUseCase: getProductsUseCase));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.getProductsUseCase});

  final GetProductsUseCase getProductsUseCase;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider(create: (context) => CartCubit())],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Fake Store Cubit MVVM',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),

        home: BlocProvider(
          create: (context) =>
              ProductCubit(getProductsUseCase: getProductsUseCase),
          child: const ProductPage(),
        ),
      ),
    );
  }
}
