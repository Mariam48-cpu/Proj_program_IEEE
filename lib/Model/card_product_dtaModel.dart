class CardProductDtamodel {
  final String image;
  final String title;
  final double price;
  final double totalPrice;
  int counter;

  CardProductDtamodel({
    required this.image,
    required this.title,
    required this.price,
    required this.totalPrice,
    this.counter = 0,
  });
}