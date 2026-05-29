import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import '../../domain/entities/product_entity.dart';
import '../../domain/interface/abstract_product_repository.dart';
import '../models/product_model.dart';

class ProductRepositoryImpl implements AbstractProductRepository {
  @override
  Future<Either<String, List<ProductEntity>>> getProducts() async {
    try {
      final response = await http.get(
        Uri.parse('https://fakestoreapi.com/products'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        final List<ProductModel> products = jsonList
            .map((json) => ProductModel.fromJson(json))
            .toList();

        return Right(products); // Trả về Thành công (Right)
      } else {
        return const Left("Lỗi Server: Không thể lấy dữ liệu");
      }
    } catch (e) {
      return const Left(
        "Mất kết nối mạng. Vui lòng kiểm tra lại!",
      ); // Trả về Thất bại (Left)
    }
  }
}
