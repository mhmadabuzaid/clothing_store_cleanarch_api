import '../../domain/entities/product.dart';

class ProductModel extends Product {
  ProductModel({
    required int id,
    required String title,
    required double price,
    required String description,
    required String imageUrl,
  }) : super(
         id: id,
         title: title,
         price: price,
         description: description,
         imageUrl: imageUrl,
       );

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    // 1. Safely handle the images list
    // If the list is empty, use a placeholder. If not, take the first one.
    String image = 'https://i.imgur.com/kPZFptv.png'; // Default placeholder
    if (json['images'] != null && (json['images'] as List).isNotEmpty) {
      image = json['images'][0];
    }

    // 2. Clean up messy URLs (Platzi sometimes adds brackets/quotes)
    if (image.startsWith('["')) {
      image = image
          .replaceAll('["', '')
          .replaceAll('"]', '')
          .replaceAll('"', '');
    }

    return ProductModel(
      id: json['id'],
      title: json['title'],
      // Handle int vs double safety
      price: (json['price'] as num).toDouble(),
      description: json['description'],
      imageUrl: image,
    );
  }
}
