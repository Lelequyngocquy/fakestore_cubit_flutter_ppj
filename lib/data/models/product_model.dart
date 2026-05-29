import '../../domain/entities/product_entity.dart';

class ProductModel extends ProductEntity {
  ProductModel({
    required super.id,
    required super.title,
    required super.price,
    required super.image,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      title: json['title'],
      // API có thể trả về int hoặc double cho giá tiền, nên ép kiểu .toDouble()
      price: (json['price'] as num).toDouble(),
      image: json['image'],
    );
  }
}
