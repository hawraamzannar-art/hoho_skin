class Product {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.rating,
    required this.image,
    required this.description,
    required this.ingredients,
    required this.benefits,
  });

  final String id, name, category, image, description, ingredients, benefits;
  final double price, rating;
}
