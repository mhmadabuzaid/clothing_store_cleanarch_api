class Product {
  final int id;             // Platzi uses 'int' for IDs
  final String title;
  final double price;
  final String description;
  final String imageUrl;    // We will just use the first image from the list

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.imageUrl,
  });
}