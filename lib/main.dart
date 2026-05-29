import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'data/repositories/product_repository_impl.dart';
import 'domain/usecases/get_products_usecase.dart';

import 'presentation/cart/cubit/cart_cubit.dart';
import 'presentation/home/home_page.dart';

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
    // core structure that divides which cubit
    // is responsible for which part of the application
    return BlocProvider(
      create: (context) => CartCubit(),
      // provide CarCubit for the whole app since we need to access it in multiple places
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Fake Store Cubit MVVM',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: HomePage(getProductsUseCase: getProductsUseCase),
      ),
    );
  }
}
