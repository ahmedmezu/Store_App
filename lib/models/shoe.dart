class Shoe {
  final String name;
  final String price;
  final String description;
  final String imagePath;
  int quantity;

  Shoe({
    required this.name,
    required this.price,
    required this.description,
    required this.imagePath,
    this.quantity = 1,
  });
}
