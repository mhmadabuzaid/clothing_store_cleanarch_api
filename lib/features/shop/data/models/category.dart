import '../../domain/entities/category.dart';

class CategoryModel extends Category {
  CategoryModel({required int id, required String name, required String image})
    : super(id: id, name: name, image: image);

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'],
      name: json['name'],
      image: json['image'],
    );
  }
}
