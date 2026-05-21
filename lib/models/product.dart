class Product {
  final int id;
  final String title;
  final String image;
  bool isFavorite;

  Product({
    required this.id,
    required this.title,
    required this.image,
    this.isFavorite = false,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'],
      image: json['image'],
      isFavorite: false,
    );
  }
}
