class CartItemModel {
  final int productId;
  final String title;
  final double price;
  final String image;
  final int quantity;

  CartItemModel({
    required this.productId,
    required this.title,
    required this.price,
    required this.image,
    required this.quantity,
  });

  Map<String, dynamic> toMap() => {
    'productId': productId,
    'title': title,
    'price': price,
    'image': image,
    'quantity': quantity,
  };

  factory CartItemModel.fromMap(Map<String, dynamic> map) {
    return CartItemModel(
      productId: map['productId'] as int,
      title: (map['title'] ?? '') as String,
      price: (map['price'] as num?)?.toDouble() ?? 0.0,
      image: (map['image'] ?? '') as String,
      quantity: (map['quantity'] ?? 1) as int,
    );
  }
}
