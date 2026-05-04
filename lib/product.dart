class Product {
  int id;
  String name;
  String description;
  num price;
  String image;
  String category;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.image,
    required this.category,
  });

  String getPriceInEuro() {
    return "$price€";
  }

  Map<String, dynamic> toJson() {
    return {
      'id': this.id,
      'title': this.name,
      'description': this.description,
      'price': this.price,
      'image': this.image,
      'category': this.category,
    };
  }

  factory Product.fromJson(Map<String, dynamic> map) {
    return Product(
      id: map['id'] as int,
      name: map['title'] as String,
      description: map['description'] as String,
      price: map['price'] as num,
      image: map['image'] as String,
      category: map['category'] as String,
    );
  }
}
