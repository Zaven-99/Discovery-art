class CardModel {
  String image;
  String title;
  String subtitle;
  String price;
  String category;
  bool isFavorite;
  bool isCart;
  int quantity;

  CardModel({
    required this.image,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.category,
    this.isFavorite = false,
    this.isCart = false,
    this.quantity = 0,
  });
}
